import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const _keyName = 'database_key';

Future<String> _databaseKey() async {
  const storage = FlutterSecureStorage(
    mOptions: MacOsOptions(usesDataProtectionKeychain: false),
  );
  final existing = await storage.read(key: _keyName);
  if (existing != null) return existing;
  final random = Random.secure();
  final key = [
    for (var i = 0; i < 32; i++)
      random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
  await storage.write(key: _keyName, value: key);
  return key;
}

QueryExecutor encryptedExecutor(File file, String key) =>
    NativeDatabase.createInBackground(
      file,
      setup: (db) {
        db.execute("pragma key = '$key'");
        // Dart silently falls back to the system SQLite if the bundled
        // library fails to load, and that one ignores the key.
        db.select('select sqlite3mc_version()');
      },
    );

Future<QueryExecutor> openExecutor() async {
  final key = await _databaseKey();
  final dir = await getApplicationSupportDirectory();
  return encryptedExecutor(File(p.join(dir.path, 'refuge.sqlite')), key);
}
