import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';

class EntryCollection<T extends EntryColumns, D extends Entry> {
  EntryCollection(this.name, this.table, this.fromJson, this.toRow);

  final String name;
  final TableInfo<T, D> Function(AppDatabase db) table;
  final D Function(Map<String, Object?> json) fromJson;
  final Insertable<D> Function(D entry) toRow;

  Future<List<D>> all(AppDatabase db) => (db.select(
    table(db),
  )..orderBy([(_) => OrderingTerm.asc(const CustomExpression('rowid'))])).get();

  Future<void> save(AppDatabase db, D entry) =>
      db.into(table(db)).insertOnConflictUpdate(toRow(entry));

  Future<void> remove(AppDatabase db, String id) =>
      (db.delete(table(db))..where((t) => t.id.equals(id))).go();

  Future<List<Object?>> export(AppDatabase db) async => [
    for (final entry in await all(db)) entry.toJson(),
  ];

  Future<void> replaceAll(AppDatabase db, List<Object?> json) async {
    await db.delete(table(db)).go();
    await db.batch(
      (b) => b.insertAll(table(db), [
        for (final item in json)
          toRow(fromJson((item as Map).cast<String, Object?>())),
      ]),
    );
  }
}

class SettingDocument<D> {
  const SettingDocument(this.name, this.fromJson, this.toJson, this.initial);

  final String name;
  final D Function(Map<String, Object?> json) fromJson;
  final Map<String, Object?> Function(D value) toJson;
  final D initial;

  Future<D> read(AppDatabase db) async {
    final raw = await db.setting(name);
    if (raw == null) return initial;
    return fromJson((jsonDecode(raw) as Map).cast<String, Object?>());
  }

  Future<void> write(AppDatabase db, D value) =>
      db.putSetting(name, jsonEncode(toJson(value)));

  Future<Object?> export(AppDatabase db) async =>
      switch (await db.setting(name)) {
        final raw? => jsonDecode(raw),
        null => null,
      };

  Future<void> replace(AppDatabase db, Object? json) => json == null
      ? db.deleteSetting(name)
      : db.putSetting(name, jsonEncode(json));
}

final breathingSessions = EntryCollection(
  'breathing_sessions',
  (db) => db.breathingSessions,
  BreathingSession.fromJson,
  (e) => e.toInsertable(),
);

final questionnaireResults = EntryCollection(
  'questionnaire_results',
  (db) => db.questionnaireResults,
  QuestionnaireResult.fromJson,
  (e) => e.toInsertable(),
);

final activities = EntryCollection(
  'activities',
  (db) => db.activities,
  Activity.fromJson,
  (e) => e.toInsertable(),
);

final thoughtRecords = EntryCollection(
  'thought_records',
  (db) => db.thoughtRecords,
  ThoughtRecord.fromJson,
  (e) => e.toInsertable(),
);

final crisisEntries = EntryCollection(
  'crisis_entries',
  (db) => db.crisisEntries,
  CrisisEntry.fromJson,
  (e) => e.toInsertable(),
);

final dayChecks = EntryCollection(
  'day_checks',
  (db) => db.dayChecks,
  DayCheck.fromJson,
  (e) => e.toInsertable(),
);

final sleepEntries = EntryCollection(
  'sleep_entries',
  (db) => db.sleepEntries,
  SleepEntry.fromJson,
  (e) => e.toInsertable(),
);

final problemRecords = EntryCollection(
  'problem_records',
  (db) => db.problemRecords,
  ProblemRecord.fromJson,
  (e) => e.toInsertable(),
);

final exposureLadders = EntryCollection(
  'exposure_ladders',
  (db) => db.exposureLadders,
  ExposureLadder.fromJson,
  (e) => e.toInsertable(),
);

final exposureAttempts = EntryCollection(
  'exposure_attempts',
  (db) => db.exposureAttempts,
  ExposureAttempt.fromJson,
  (e) => e.toInsertable(),
);

final compassionNotes = EntryCollection(
  'compassion_notes',
  (db) => db.compassionNotes,
  CompassionNote.fromJson,
  (e) => e.toInsertable(),
);

final selfMessages = EntryCollection(
  'self_messages',
  (db) => db.selfMessages,
  SelfMessage.fromJson,
  (e) => e.toInsertable(),
);

final mediaFiles = EntryCollection(
  'media_files',
  (db) => db.mediaFiles,
  MediaFile.fromJson,
  (e) => e.toInsertable(),
);

const crisisPlan = SettingDocument(
  'crisis_plan',
  CrisisPlan.fromJson,
  _crisisPlanJson,
  CrisisPlan(),
);

const imaginedPlace = SettingDocument(
  'imagined_place',
  ImaginedPlace.fromJson,
  _imaginedPlaceJson,
  ImaginedPlace(),
);

const reminders = SettingDocument(
  'reminders',
  ReminderSettings.fromJson,
  _remindersJson,
  ReminderSettings(),
);

const breathingPreferences = SettingDocument(
  'breathing_preferences',
  BreathingPreferences.fromJson,
  _breathingPreferencesJson,
  BreathingPreferences(),
);

const compassionOffer = SettingDocument(
  'compassion_offer',
  CompassionOffer.fromJson,
  _compassionOfferJson,
  CompassionOffer(),
);

Map<String, Object?> _breathingPreferencesJson(BreathingPreferences p) =>
    p.toJson();
Map<String, Object?> _compassionOfferJson(CompassionOffer o) => o.toJson();
Map<String, Object?> _crisisPlanJson(CrisisPlan plan) => plan.toJson();
Map<String, Object?> _imaginedPlaceJson(ImaginedPlace place) => place.toJson();
Map<String, Object?> _remindersJson(ReminderSettings s) => s.toJson();

final List<EntryCollection> entryCollections = [
  breathingSessions,
  questionnaireResults,
  activities,
  thoughtRecords,
  crisisEntries,
  dayChecks,
  sleepEntries,
  problemRecords,
  exposureLadders,
  exposureAttempts,
  compassionNotes,
  selfMessages,
  mediaFiles,
];

const List<SettingDocument> settingDocuments = [
  crisisPlan,
  imaginedPlace,
  reminders,
  breathingPreferences,
  compassionOffer,
];
