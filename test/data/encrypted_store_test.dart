import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/connection/native.dart';
import 'package:refuge/data/connection/store.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';

class FakeVault implements KeyVault {
  String? key;
  var broken = false;
  var deletions = 0;

  @override
  Future<String?> read() async => broken ? throw StateError('keystore') : key;

  @override
  Future<void> write(String key) async => this.key = key;

  @override
  Future<void> delete() async {
    key = null;
    broken = false;
    deletions++;
  }
}

Matcher keyProblem(KeyProblem problem) =>
    throwsA(isA<KeyException>().having((e) => e.problem, 'problem', problem));

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory directory;
  late FakeVault vault;
  late EncryptedStore store;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('refuge');
    addTearDown(() => directory.delete(recursive: true));
    vault = FakeVault();
    store = EncryptedStore(directory: directory, vault: vault);
  });

  Future<void> writePlan() async {
    final db = AppDatabase(await store.open());
    await crisisPlan.write(db, const CrisisPlan(safePlace: 'chambre'));
    await db.close();
  }

  Future<String> readPlan() async {
    final db = AppDatabase(await store.open());
    addTearDown(db.close);
    await db.checkReadable();
    return (await crisisPlan.read(db)).safePlace;
  }

  List<Directory> setAside() => [
    for (final entry in directory.listSync())
      if (entry is Directory) entry,
  ];

  test('the first launch creates a key that opens the data again', () async {
    await writePlan();

    expect(vault.key, hasLength(64));
    expect(await readPlan(), 'chambre');
  });

  test('a lost key is never replaced while a database exists', () async {
    await writePlan();
    final bytes = store.file.readAsBytesSync();
    vault.key = null;

    await expectLater(store.open(), keyProblem(KeyProblem.lost));

    expect(vault.key, isNull);
    expect(store.file.readAsBytesSync(), bytes);
  });

  test('a key store that fails leaves the key and the data alone', () async {
    await writePlan();
    final key = vault.key;
    final bytes = store.file.readAsBytesSync();
    vault.broken = true;

    await expectLater(store.open(), keyProblem(KeyProblem.unreadable));

    expect(vault.key, key);
    expect(vault.deletions, 0);
    expect(store.file.readAsBytesSync(), bytes);
  });

  test(
    'an empty file left by an interrupted start is not a database',
    () async {
      store.file.createSync();

      expect(await readPlan(), '');
      expect(vault.key, hasLength(64));
    },
  );

  test('the wrong key fails the readability check', () async {
    await writePlan();
    vault.key = 'cd' * 32;

    final db = AppDatabase(await store.open());
    addTearDown(db.close);
    await expectLater(db.checkReadable(), throwsA(anything));
  });

  test('data set aside is kept on disk and the app starts empty', () async {
    await writePlan();
    final bytes = store.file.readAsBytesSync();
    File('${store.file.path}-journal').writeAsStringSync('journal');
    vault.key = null;

    await store.setAside();

    expect(store.file.existsSync(), isFalse);
    expect(File('${store.file.path}-journal').existsSync(), isFalse);
    final folder = setAside().single;
    expect(p.basename(folder.path), startsWith('set-aside-'));
    expect(File(p.join(folder.path, 'refuge.sqlite')).readAsBytesSync(), bytes);
    expect(
      File(p.join(folder.path, 'refuge.sqlite-journal')).existsSync(),
      isTrue,
    );
    expect(await readPlan(), '');
    expect(vault.key, hasLength(64));
  });

  test('a key that still reads is kept when the data is set aside', () async {
    await writePlan();
    final key = vault.key;
    store.file.writeAsStringSync('damaged');

    await store.setAside();

    expect(vault.key, key);
    expect(vault.deletions, 0);
    expect(await readPlan(), '');
  });

  test('a key that cannot be read is replaced when starting over', () async {
    await writePlan();
    final key = vault.key;
    vault.broken = true;

    await store.setAside();

    expect(vault.deletions, 1);
    expect(await readPlan(), '');
    expect(vault.key, isNot(key));
  });

  test('a key store that cannot even forget the key moves nothing', () async {
    await writePlan();
    final failing = _StuckVault();

    await expectLater(
      EncryptedStore(directory: directory, vault: failing).setAside(),
      throwsStateError,
    );

    expect(store.file.existsSync(), isTrue);
    expect(setAside(), isEmpty);
  });
}

class _StuckVault implements KeyVault {
  @override
  Future<String?> read() async => throw StateError('keystore');

  @override
  Future<void> write(String key) async => throw StateError('keystore');

  @override
  Future<void> delete() async => throw StateError('keystore');
}
