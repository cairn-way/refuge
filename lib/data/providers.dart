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
    crisisPlanProvider,
    imaginedPlaceProvider,
    reminderSettingsProvider,
    breathingPreferencesProvider,
    compassionOfferProvider,
  ]) {
    ref.invalidate(provider);
  }
}
