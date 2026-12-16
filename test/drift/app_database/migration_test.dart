// dart format width=80
// ignore_for_file: unused_local_variable, unused_import
import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/database.dart';

import 'generated/schema.dart';

import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;
import 'generated/schema_v4.dart' as v4;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('simple database migrations', () {
    // These simple tests verify all possible schema updates with a simple (no
    // data) migration. This is a quick way to ensure that written database
    // migrations properly alter the schema.
    const versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      group('from $fromVersion', () {
        for (final toVersion in versions.skip(i + 1)) {
          test('to $toVersion', () async {
            final schema = await verifier.schemaAt(fromVersion);
            final db = AppDatabase(schema.newConnection());
            await verifier.migrateAndValidate(db, toVersion);
            await db.close();
          });
        }
      });
    }
  });

  test('migration from v1 to v2 keeps the existing rows', () async {
    const dayChecks = [
      v1.DayChecksData(id: '2026-12-01', mood: 'good'),
      v1.DayChecksData(id: '2026-12-02', mood: 'hard'),
    ];
    const settings = [v1.SettingsData(key: 'locale', value: 'fr')];

    await verifier.testWithDataIntegrity(
      oldVersion: 1,
      newVersion: 2,
      createOld: v1.DatabaseAtV1.new,
      createNew: v2.DatabaseAtV2.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.dayChecks, dayChecks);
        batch.insertAll(oldDb.settings, settings);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.dayChecks).get(), const [
          v2.DayChecksData(id: '2026-12-01', mood: 'good'),
          v2.DayChecksData(id: '2026-12-02', mood: 'hard'),
        ]);
        expect(await newDb.select(newDb.settings).get(), const [
          v2.SettingsData(key: 'locale', value: 'fr'),
        ]);
        expect(await newDb.select(newDb.exposureLadders).get(), isEmpty);
      },
    );
  });

  test('migration from v2 to v3 keeps the existing rows', () async {
    const attempts = [
      v2.ExposureAttemptsData(
        id: 'a',
        ladder: 'l',
        step: 's',
        at: '2026-12-01T10:00:00.000',
        expectation: 'Il va raccrocher',
        fearPeak: 6,
        outcome: '',
      ),
    ];

    await verifier.testWithDataIntegrity(
      oldVersion: 2,
      newVersion: 3,
      createOld: v2.DatabaseAtV2.new,
      createNew: v3.DatabaseAtV3.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.exposureAttempts, attempts);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.exposureAttempts).get(), const [
          v3.ExposureAttemptsData(
            id: 'a',
            ladder: 'l',
            step: 's',
            at: '2026-12-01T10:00:00.000',
            expectation: 'Il va raccrocher',
            fearPeak: 6,
            outcome: '',
          ),
        ]);
        expect(await newDb.select(newDb.compassionNotes).get(), isEmpty);
      },
    );
  });

  test('migration from v3 to v4 keeps the existing rows', () async {
    const settings = [
      v3.SettingsData(key: 'crisis_plan', value: '{"safePlace":"chambre"}'),
    ];

    await verifier.testWithDataIntegrity(
      oldVersion: 3,
      newVersion: 4,
      createOld: v3.DatabaseAtV3.new,
      createNew: v4.DatabaseAtV4.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) => batch.insertAll(oldDb.settings, settings),
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.settings).get(), const [
          v4.SettingsData(key: 'crisis_plan', value: '{"safePlace":"chambre"}'),
        ]);
        expect(await newDb.select(newDb.selfMessages).get(), isEmpty);
        expect(await newDb.select(newDb.mediaFiles).get(), isEmpty);
      },
    );
  });
}
