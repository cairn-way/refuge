import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/database.dart';

const _format = 'refuge-backup';

// A file says how many iterations it was written with. One that asks for far
// more than any version of Refuge has used is not a backup.
const _maxIterations = 10000000;

enum BackupError { wrongPassword, invalidFile }

class BackupException implements Exception {
  const BackupException(this.error);

  final BackupError error;
}

class BackupCodec {
  const BackupCodec({this.iterations = 600000});

  final int iterations;

  Future<Uint8List> encode(Map<String, Object?> data, String password) async {
    final random = Random.secure();
    final salt = List.generate(16, (_) => random.nextInt(256));
    final key = await _key(password, salt, iterations);
    final box = await AesGcm.with256bits().encrypt(
      utf8.encode(jsonEncode({'version': 1, 'data': data})),
      secretKey: key,
    );
    return utf8.encode(
      jsonEncode({
        'format': _format,
        'version': 1,
        'kdf': 'pbkdf2-hmac-sha256',
        'iterations': iterations,
        'salt': base64Encode(salt),
        'nonce': base64Encode(box.nonce),
        'mac': base64Encode(box.mac.bytes),
        'data': base64Encode(box.cipherText),
      }),
    );
  }

  Future<Map<String, Object?>> decode(List<int> bytes, String password) async {
    final Map<String, Object?> envelope;
    final SecretBox box;
    final List<int> salt;
    final int fileIterations;
    try {
      envelope = (jsonDecode(utf8.decode(bytes)) as Map).cast();
      if (envelope['format'] != _format) {
        throw const BackupException(BackupError.invalidFile);
      }
      salt = base64Decode(envelope['salt'] as String);
      fileIterations = envelope['iterations'] as int;
      if (fileIterations < 1 || fileIterations > _maxIterations) {
        throw const BackupException(BackupError.invalidFile);
      }
      box = SecretBox(
        base64Decode(envelope['data'] as String),
        nonce: base64Decode(envelope['nonce'] as String),
        mac: Mac(base64Decode(envelope['mac'] as String)),
      );
    } on BackupException {
      rethrow;
    } catch (_) {
      throw const BackupException(BackupError.invalidFile);
    }
    final key = await _key(password, salt, fileIterations);
    final List<int> clear;
    try {
      clear = await AesGcm.with256bits().decrypt(box, secretKey: key);
    } on SecretBoxAuthenticationError {
      throw const BackupException(BackupError.wrongPassword);
    }
    final payload = (jsonDecode(utf8.decode(clear)) as Map)
        .cast<String, Object?>();
    return (payload['data'] as Map).cast<String, Object?>();
  }

  // Pure Dart PBKDF2 takes a few seconds on a phone: keep it off the UI
  // thread (compute runs inline on the web, where there are no isolates).
  static Future<SecretKey> _key(
    String password,
    List<int> salt,
    int iterations,
  ) async {
    final bytes = await compute(_derive, (password, salt, iterations));
    return SecretKey(bytes);
  }
}

Future<Map<String, Object?>> exportData(AppDatabase db) async => {
  for (final c in entryCollections) c.name: await c.export(db),
  for (final d in settingDocuments) d.name: await d.export(db),
};

Future<void> importData(AppDatabase db, Map<String, Object?> data) =>
    db.transaction(() async {
      for (final c in entryCollections) {
        await c.replaceAll(db, data[c.name] as List<Object?>? ?? const []);
      }
      for (final d in settingDocuments) {
        await d.replace(db, data[d.name]);
      }
    });

Future<List<int>> _derive((String, List<int>, int) input) async {
  final (password, salt, iterations) = input;
  final key = await Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: iterations,
    bits: 256,
  ).deriveKeyFromPassword(password: password, nonce: salt);
  return key.extractBytes();
}
