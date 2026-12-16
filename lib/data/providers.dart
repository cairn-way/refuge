import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:refuge/data/collections.dart' as c;
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';

class EntryList<D extends Entry> extends AsyncNotifier<List<D>> {
  EntryList(this.collection);

  final c.EntryCollection<EntryColumns, D> collection;

  AppDatabase get _db => ref.read(databaseProvider);

  @override
  Future<List<D>> build() => collection.all(ref.watch(databaseProvider));

  Future<void> save(D entry) async {
    await collection.save(_db, entry);
    state = AsyncData(await collection.all(_db));
  }

  Future<void> remove(String id) async {
    await collection.remove(_db, id);
    state = AsyncData(await collection.all(_db));
  }
}

class SelfMessageList extends EntryList<SelfMessage> {
  SelfMessageList() : super(c.selfMessages);

  @override
  Future<List<SelfMessage>> build() async => _ordered(await super.build());

  static List<SelfMessage> _ordered(List<SelfMessage> messages) =>
      [...messages]..sort((a, b) => a.position.compareTo(b.position));

  Future<void> _reload() async =>
      state = AsyncData(_ordered(await collection.all(_db)));

  /// Saves [message] with its recording, or drops the recording it had when
  /// [media] is null.
  Future<void> saveWith(SelfMessage message, MediaFile? media) async {
    await _db.transaction(() async {
      await collection.save(_db, message);
      if (media == null) {
        await c.mediaFiles.remove(_db, message.id);
      } else {
        await c.mediaFiles.save(_db, media);
      }
    });
    await _reload();
  }

  @override
  Future<void> save(SelfMessage entry) async {
    await collection.save(_db, entry);
    await _reload();
  }

  @override
  Future<void> remove(String id) async {
    await _db.transaction(() async {
      await collection.remove(_db, id);
      await c.mediaFiles.remove(_db, id);
    });
    await _reload();
  }

  Future<void> reorder(List<SelfMessage> messages) async {
    state = AsyncData([for (final (i, m) in messages.indexed) m.movedTo(i)]);
    await _db.batch(
      (b) => b.insertAllOnConflictUpdate(_db.selfMessages, [
        for (final m in state.requireValue) m.toInsertable(),
      ]),
    );
  }

  int get nextPosition => switch (state.value) {
    [..., final last] => last.position + 1,
    _ => 0,
  };
}

/// A recording, read from the database only when it is about to be played.
final mediaFileProvider = FutureProvider.autoDispose.family<MediaFile?, String>(
  (ref, id) async {
    final db = ref.watch(databaseProvider);
    return (db.select(
      db.mediaFiles,
    )..where((m) => m.id.equals(id))).getSingleOrNull();
  },
);

class SettingNotifier<D> extends AsyncNotifier<D> {
  SettingNotifier(this.document);

  final c.SettingDocument<D> document;

  @override
  Future<D> build() => document.read(ref.watch(databaseProvider));

  Future<void> save(D value) async {
    state = AsyncData(value);
    await document.write(ref.read(databaseProvider), value);
  }
}

typedef EntryListProvider<D extends Entry> =
    AsyncNotifierProvider<EntryList<D>, List<D>>;

EntryListProvider<D> _entries<D extends Entry>(
  c.EntryCollection<EntryColumns, D> collection,
) => AsyncNotifierProvider(() => EntryList(collection));

final breathingSessionsProvider = _entries(c.breathingSessions);
final questionnaireResultsProvider = _entries(c.questionnaireResults);
final activitiesProvider = _entries(c.activities);
final thoughtRecordsProvider = _entries(c.thoughtRecords);
final crisisEntriesProvider = _entries(c.crisisEntries);
final dayChecksProvider = _entries(c.dayChecks);
final sleepEntriesProvider = _entries(c.sleepEntries);
final problemRecordsProvider = _entries(c.problemRecords);
final exposureLaddersProvider = _entries(c.exposureLadders);
final exposureAttemptsProvider = _entries(c.exposureAttempts);
final compassionNotesProvider = _entries(c.compassionNotes);
final selfMessagesProvider =
    AsyncNotifierProvider<SelfMessageList, List<SelfMessage>>(
      SelfMessageList.new,
    );

final crisisPlanProvider =
    AsyncNotifierProvider<SettingNotifier<CrisisPlan>, CrisisPlan>(
      () => SettingNotifier(c.crisisPlan),
    );

final imaginedPlaceProvider =
    AsyncNotifierProvider<SettingNotifier<ImaginedPlace>, ImaginedPlace>(
      () => SettingNotifier(c.imaginedPlace),
    );

final reminderSettingsProvider =
    AsyncNotifierProvider<SettingNotifier<ReminderSettings>, ReminderSettings>(
      () => SettingNotifier(c.reminders),
    );

final breathingPreferencesProvider =
    AsyncNotifierProvider<
      SettingNotifier<BreathingPreferences>,
      BreathingPreferences
    >(() => SettingNotifier(c.breathingPreferences));

final compassionOfferProvider =
    AsyncNotifierProvider<SettingNotifier<CompassionOffer>, CompassionOffer>(
      () => SettingNotifier(c.compassionOffer),
    );

void invalidateStoredData(WidgetRef ref) {
  for (final provider in [
    breathingSessionsProvider,
    questionnaireResultsProvider,
    activitiesProvider,
    thoughtRecordsProvider,
    crisisEntriesProvider,
    dayChecksProvider,
    sleepEntriesProvider,
    problemRecordsProvider,
    exposureLaddersProvider,
    exposureAttemptsProvider,
    compassionNotesProvider,
    selfMessagesProvider,
    mediaFileProvider,
    crisisPlanProvider,
    imaginedPlaceProvider,
    reminderSettingsProvider,
    breathingPreferencesProvider,
    compassionOfferProvider,
  ]) {
    ref.invalidate(provider);
  }
}
