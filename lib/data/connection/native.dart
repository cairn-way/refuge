import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:refuge/data/connection/store.dart';

const dataStore = DataStore(open: _open, setAside: _setAside);

Future<EncryptedStore> _store() async => EncryptedStore(
  directory: await getApplicationSupportDirectory(),
  vault: const SecureStorageVault(),
);

Future<QueryExecutor> _open() async => (await _store()).open();

Future<void> _setAside() async => (await _store()).setAside();

/// Where the database key is kept.
abstract interface class KeyVault {
  Future<String?> read();

  Future<void> write(String key);

  /// Removes the key, even one that can no longer be read.
  Future<void> delete();
}

class SecureStorageVault implements KeyVault {
  const SecureStorageVault();

  static const _name = 'database_key';
  static const _storage = FlutterSecureStorage(
    // By default the plugin erases everything it stores as soon as the
    // Keystore fails once, and the database key would be gone without a word.
    aOptions: AndroidOptions(resetOnError: false),
    mOptions: MacOsOptions(usesDataProtectionKeychain: false),
  );

  @override
  Future<String?> read() => _storage.read(key: _name);

  @override
  Future<void> write(String key) => _storage.write(key: _name, value: key);

  @override
  Future<void> delete() => _storage.delete(
    key: _name,
    // A broken Keystore fails every call, this one included, unless the
    // plugin is allowed to reset itself.
    aOptions: const AndroidOptions(resetOnError: true),
  );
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

class EncryptedStore {
  const EncryptedStore({required this.directory, required this.vault});

  final Directory directory;
  final KeyVault vault;

  File get file => File(p.join(directory.path, 'refuge.sqlite'));

  Future<QueryExecutor> open() async {
    final String key;
    try {
      key = await vault.read() ?? await _createKey();
    } on KeyException {
      rethrow;
    } catch (error) {
      throw KeyException(KeyProblem.unreadable, error);
    }
    return encryptedExecutor(file, key);
  }

  Future<String> _createKey() async {
    // A new key could never open the database that is already there.
    if (file.existsSync() && file.lengthSync() > 0) {
      throw const KeyException(KeyProblem.lost);
    }
    final random = Random.secure();
    final key = [
      for (var i = 0; i < 32; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    await vault.write(key);
    return key;
  }

  /// Moves the database into a folder of its own, where nothing reads it. A
  /// key that still reads is kept, so that the file stays recoverable.
  Future<void> setAside() async {
    try {
      await vault.read();
    } catch (_) {
      await vault.delete();
    }
    final stamp = DateTime.now()
        .toIso8601String()
        .split('.')
        .first
        .replaceAll(':', '-');
    final target = Directory(p.join(directory.path, 'set-aside-$stamp'));
    // A journal left next to a new database would be replayed into it.
    for (final suffix in const ['', '-journal', '-wal', '-shm']) {
      final part = File('${file.path}$suffix');
      if (!part.existsSync()) continue;
      target.createSync(recursive: true);
      part.renameSync(p.join(target.path, p.basename(part.path)));
    }
  }
}
