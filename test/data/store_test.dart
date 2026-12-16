import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/data/backup.dart';
import 'package:refuge/data/collections.dart';
import 'package:refuge/data/connection/native.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';

import '../helpers.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() {
    db = testDatabase();
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
  });

  test('activities are saved, updated in place and removed', () async {
    final notifier = container.read(activitiesProvider.notifier);
    final first = Activity(
      id: 'a',
      title: 'Marcher',
      plannedFor: DateTime(2026, 12, 9),
    );
    final second = Activity(
      id: 'b',
      title: 'Appeler Paul',
      plannedFor: DateTime(2026, 12, 10),
    );
    await notifier.save(first);
    await notifier.save(second);
    await notifier.save(
      first.complete(at: DateTime(2026, 12, 9, 18), pleasure: 6, mastery: 4),
    );

    final saved = await container.read(activitiesProvider.future);
    expect(saved.map((a) => a.id), ['a', 'b']);
    expect(saved.first.done, isTrue);
    expect(saved.first.pleasure, 6);

    await notifier.remove('a');
    expect(await activities.all(db), hasLength(1));
  });

  test('entries survive a restart', () async {
    await container
        .read(questionnaireResultsProvider.notifier)
        .save(
          QuestionnaireResult(
            id: 'r',
            at: DateTime(2026, 12, 9, 14, 30),
            questionnaire: 'gad7',
            answers: const [1, 2, 3, 0, 1, 2, 3],
          ),
        );
    final restarted = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(restarted.dispose);
    final results = await restarted.read(questionnaireResultsProvider.future);
    expect(gad7.scoreOf(results.single.answers), 12);
    expect(results.single.at, DateTime(2026, 12, 9, 14, 30));
  });

  test('every collection round-trips through the backup format', () async {
    final day = DateTime(2026, 12, 3);
    await crisisEntries.save(
      db,
      CrisisEntry(
        id: 'c',
        at: day,
        kind: CrisisKind.shutdown,
        triggers: const ['noise'],
        sensoryLoad: 8,
        fatigue: 6,
        situation: 'Gare',
        warningSigns: '',
        helped: '',
        madeWorse: '',
        emotions: const ['overwhelmed'],
      ),
    );
    await sleepEntries.save(
      db,
      SleepEntry(
        night: day,
        bedTime: 23 * 60,
        wakeTime: 7 * 60,
        latency: 15,
        awakenings: 1,
        quality: 6,
      ),
    );
    await problemRecords.save(
      db,
      ProblemRecord(
        id: 'p',
        at: day,
        problem: 'Dossier',
        options: const [ProblemOption(text: 'Appeler', pros: 'rapide')],
        chosen: 0,
      ),
    );
    await exposureLadders.save(
      db,
      ExposureLadder(
        id: 'l',
        at: day,
        fear: 'Téléphoner',
        steps: const [ExposureStep(id: 's', text: 'Appeler un ami', fear: 3)],
      ),
    );
    await exposureAttempts.save(
      db,
      ExposureAttempt(id: 'a', ladder: 'l', step: 's', at: day, fearPeak: 4),
    );
    await compassionNotes.save(
      db,
      CompassionNote(
        id: 'n',
        at: day,
        crisis: 'c',
        toSelf: "J'étais épuisé",
        blameBefore: 8,
      ),
    );
    await crisisPlan.write(db, const CrisisPlan(safePlace: 'chambre'));
    await imaginedPlace.write(db, const ImaginedPlace(sound: 'la pluie'));
    await compassionOffer.write(db, CompassionOffer(declinedUpTo: day));
    await selfMessages.save(
      db,
      const SelfMessage(
        id: 'm',
        position: 0,
        kind: SelfMessageKind.audio,
        body: 'Ça passe',
        seconds: 12,
      ),
    );
    await mediaFiles.save(
      db,
      MediaFile(
        id: 'm',
        mime: 'audio/mp4',
        bytes: Uint8List.fromList([0, 1, 255]),
      ),
    );

    final codec = const BackupCodec(iterations: 1000);
    final bytes = await codec.encode(await exportData(db), 'pw');
    final copy = testDatabase();
    await importData(copy, await codec.decode(bytes, 'pw'));

    final crisis = (await crisisEntries.all(copy)).single;
    expect(crisis.triggers, ['noise']);
    expect(crisis.emotions, ['overwhelmed']);
    expect((await sleepEntries.all(copy)).single.minutesInBed, 8 * 60);
    expect(
      (await problemRecords.all(copy)).single.options.single.pros,
      'rapide',
    );
    expect((await exposureLadders.all(copy)).single.steps.single.fear, 3);
    expect((await exposureAttempts.all(copy)).single.fearPeak, 4);
    final note = (await compassionNotes.all(copy)).single;
    expect(note.crisis, 'c');
    expect(note.toSelf, "J'étais épuisé");
    expect(note.blameBefore, 8);
    expect(note.blameAfter, isNull);
    expect((await crisisPlan.read(copy)).safePlace, 'chambre');
    expect((await imaginedPlace.read(copy)).sound, 'la pluie');
    expect((await compassionOffer.read(copy)).declinedUpTo, day);
    final message = (await selfMessages.all(copy)).single;
    expect(message.kind, SelfMessageKind.audio);
    expect(message.body, 'Ça passe');
    expect(message.seconds, 12);
    final media = (await mediaFiles.all(copy)).single;
    expect(media.mime, 'audio/mp4');
    expect(media.bytes, [0, 1, 255]);
  });

  test('messages to oneself keep their order and their recordings', () async {
    final notifier = container.read(selfMessagesProvider.notifier);
    await container.read(selfMessagesProvider.future);
    SelfMessage message(String id, SelfMessageKind kind) => SelfMessage(
      id: id,
      position: notifier.nextPosition,
      kind: kind,
      body: id,
    );
    await notifier.saveWith(message('a', SelfMessageKind.text), null);
    await notifier.saveWith(
      message('b', SelfMessageKind.video),
      MediaFile(id: 'b', mime: 'video/mp4', bytes: Uint8List(4)),
    );
    await notifier.saveWith(message('c', SelfMessageKind.text), null);

    final saved = await container.read(selfMessagesProvider.future);
    expect(saved.map((m) => m.id), ['a', 'b', 'c']);
    await notifier.reorder([saved[2], saved[0], saved[1]]);
    expect(
      (await container.read(selfMessagesProvider.future)).map((m) => m.id),
      ['c', 'a', 'b'],
    );
    container.invalidate(selfMessagesProvider);
    expect(
      (await container.read(selfMessagesProvider.future)).map((m) => m.id),
      ['c', 'a', 'b'],
    );

    final video = (await container.read(selfMessagesProvider.future)).last;
    await notifier.save(
      SelfMessage(
        id: video.id,
        position: video.position,
        kind: video.kind,
        body: 'renamed',
      ),
    );
    expect(
      (await container.read(mediaFileProvider('b').future))!.bytes,
      hasLength(4),
      reason: 'renaming keeps the recording',
    );

    await notifier.remove('b');
    expect(await mediaFiles.all(db), isEmpty);
    expect(
      (await container.read(selfMessagesProvider.future)).map((m) => m.id),
      ['c', 'a'],
    );
  });

  test('the database file is encrypted', () async {
    final dir = await Directory.systemTemp.createTemp('refuge');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/test.sqlite');
    final key = 'ab' * 32;

    final db = AppDatabase(encryptedExecutor(file, key));
    await crisisPlan.write(db, const CrisisPlan(safePlace: 'chambre'));
    await db.close();
    expect(latin1.decode(await file.readAsBytes()), isNot(contains('chambre')));

    final reopened = AppDatabase(encryptedExecutor(file, key));
    expect((await crisisPlan.read(reopened)).safePlace, 'chambre');
    await reopened.close();

    final wrongKey = AppDatabase(encryptedExecutor(file, 'cd' * 32));
    await expectLater(crisisPlan.read(wrongKey), throwsA(anything));
    await wrongKey.close();
  });
}
