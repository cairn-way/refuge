import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:refuge/data/database.steps.dart';
import 'package:refuge/data/models.dart';

part 'database.g.dart';

mixin EntryColumns on Table {
  TextColumn get id => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class JsonConverter<T> extends TypeConverter<T, String> {
  const JsonConverter(this.decode, this.encode);

  final T Function(Object? json) decode;
  final Object? Function(T value) encode;

  @override
  T fromSql(String fromDb) => decode(jsonDecode(fromDb));

  @override
  String toSql(T value) => jsonEncode(encode(value));
}

List<String> _strings(Object? json) => (json as List).cast<String>();
List<int> _ints(Object? json) => (json as List).cast<int>();
List<ProblemOption> _options(Object? json) => [
  for (final o in json as List)
    ProblemOption.fromJson((o as Map).cast<String, Object?>()),
];

List<ExposureStep> _steps(Object? json) => [
  for (final s in json as List)
    ExposureStep.fromJson((s as Map).cast<String, Object?>()),
];

const stringList = JsonConverter<List<String>>(_strings, _identity);
const intList = JsonConverter<List<int>>(_ints, _identity);
const problemOptions = JsonConverter<List<ProblemOption>>(
  _options,
  _encodeOptions,
);

const exposureSteps = JsonConverter<List<ExposureStep>>(_steps, _encodeSteps);

Object? _identity(Object? value) => value;
Object? _encodeSteps(List<ExposureStep> steps) => [
  for (final s in steps) s.toJson(),
];
Object? _encodeOptions(List<ProblemOption> options) => [
  for (final o in options) o.toJson(),
];

@UseRowClass(BreathingSession, generateInsertable: true)
class BreathingSessions extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get protocol => text()();
  IntColumn get seconds => integer()();
  IntColumn get stressBefore => integer().nullable()();
  IntColumn get stressAfter => integer().nullable()();
}

@UseRowClass(QuestionnaireResult, generateInsertable: true)
class QuestionnaireResults extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get questionnaire => text()();
  TextColumn get answers => text().map(intList)();
}

@UseRowClass(Activity, generateInsertable: true)
class Activities extends Table with EntryColumns {
  TextColumn get title => text()();
  DateTimeColumn get plannedFor => dateTime()();
  DateTimeColumn get doneAt => dateTime().nullable()();
  IntColumn get pleasure => integer().nullable()();
  IntColumn get mastery => integer().nullable()();
}

@UseRowClass(ThoughtRecord, generateInsertable: true)
class ThoughtRecords extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get situation => text()();
  TextColumn get emotion => text()();
  IntColumn get intensityBefore => integer().nullable()();
  TextColumn get automaticThought => text()();
  TextColumn get evidenceFor => text()();
  TextColumn get evidenceAgainst => text()();
  TextColumn get balancedThought => text()();
  IntColumn get intensityAfter => integer().nullable()();
}

@UseRowClass(CrisisEntry, generateInsertable: true)
class CrisisEntries extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get kind => textEnum<CrisisKind>()();
  TextColumn get triggers => text().map(stringList)();
  IntColumn get sensoryLoad => integer().nullable()();
  IntColumn get fatigue => integer().nullable()();
  TextColumn get situation => text()();
  TextColumn get warningSigns => text()();
  TextColumn get helped => text()();
  TextColumn get madeWorse => text()();
  TextColumn get emotions => text().map(stringList)();
  TextColumn get bodySignals => text().map(stringList)();
}

@UseRowClass(DayCheck, constructor: 'fromRow', generateInsertable: true)
class DayChecks extends Table with EntryColumns {
  TextColumn get mood => textEnum<DayMood>()();
}

@UseRowClass(SleepEntry, constructor: 'fromRow', generateInsertable: true)
class SleepEntries extends Table with EntryColumns {
  IntColumn get bedTime => integer()();
  IntColumn get wakeTime => integer()();
  IntColumn get latency => integer()();
  IntColumn get awakenings => integer()();
  IntColumn get quality => integer()();
}

@UseRowClass(ProblemRecord, generateInsertable: true)
class ProblemRecords extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get problem => text()();
  TextColumn get goal => text()();
  TextColumn get options => text().map(problemOptions)();
  IntColumn get chosen => integer().nullable()();
  TextColumn get plan => text()();
  TextColumn get outcome => text()();
  IntColumn get solved => integer().nullable()();
}

@UseRowClass(ExposureLadder, generateInsertable: true)
class ExposureLadders extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get fear => text()();
  TextColumn get goal => text()();
  TextColumn get steps => text().map(exposureSteps)();
}

@UseRowClass(ExposureAttempt, generateInsertable: true)
class ExposureAttempts extends Table with EntryColumns {
  TextColumn get ladder => text()();
  TextColumn get step => text()();
  DateTimeColumn get at => dateTime()();
  TextColumn get expectation => text()();
  IntColumn get fearBefore => integer().nullable()();
  IntColumn get fearPeak => integer().nullable()();
  IntColumn get fearAfter => integer().nullable()();
  TextColumn get outcome => text()();
}

@UseRowClass(CompassionNote, generateInsertable: true)
class CompassionNotes extends Table with EntryColumns {
  DateTimeColumn get at => dateTime()();
  TextColumn get crisis => text().nullable()();
  TextColumn get event => text()();
  TextColumn get selfTalk => text()();
  TextColumn get toFriend => text()();
  TextColumn get toSelf => text()();
  IntColumn get blameBefore => integer().nullable()();
  IntColumn get blameAfter => integer().nullable()();
}

@UseRowClass(SelfMessage, generateInsertable: true)
class SelfMessages extends Table with EntryColumns {
  IntColumn get position => integer()();
  TextColumn get kind => textEnum<SelfMessageKind>()();
  TextColumn get body => text()();
  IntColumn get seconds => integer().nullable()();
}

@UseRowClass(MediaFile, generateInsertable: true)
class MediaFiles extends Table with EntryColumns {
  TextColumn get mime => text()();
  BlobColumn get bytes => blob()();
}

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    BreathingSessions,
    QuestionnaireResults,
    Activities,
    ThoughtRecords,
    CrisisEntries,
    DayChecks,
    SleepEntries,
    ProblemRecords,
    ExposureLadders,
    ExposureAttempts,
    CompassionNotes,
    SelfMessages,
    MediaFiles,
    Settings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: stepByStep(
      from1To2: (m, schema) async {
        await m.createTable(schema.exposureLadders);
        await m.createTable(schema.exposureAttempts);
      },
      from2To3: (m, schema) => m.createTable(schema.compassionNotes),
      from3To4: (m, schema) async {
        await m.createTable(schema.selfMessages);
        await m.createTable(schema.mediaFiles);
      },
    ),
  );

  /// Reads the schema, which fails on a damaged file or with the wrong key.
  /// Without it the failure would only show later, in every screen.
  Future<void> checkReadable() =>
      customSelect('select count(*) from sqlite_master').get();

  Future<String?> setting(String key) async {
    final row = await (select(
      settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> putSetting(String key, String value) => into(settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  Future<void> deleteSetting(String key) =>
      (delete(settings)..where((s) => s.key.equals(key))).go();
}

final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider must be overridden'),
);
