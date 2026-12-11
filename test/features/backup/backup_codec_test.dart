import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/backup.dart';

void main() {
  const codec = BackupCodec(iterations: 1000);
  final data = {
    'activities': [
      {'id': '1'},
    ],
    'crisis_plan': {'safePlace': 'chambre'},
  };

  test('a backup decrypts with the right password only', () async {
    final bytes = await codec.encode(data, 'correct horse');
    expect(utf8.decode(bytes), isNot(contains('chambre')));
    expect(await codec.decode(bytes, 'correct horse'), data);
    await expectLater(
      codec.decode(bytes, 'wrong password'),
      throwsA(
        isA<BackupException>().having(
          (e) => e.error,
          'error',
          BackupError.wrongPassword,
        ),
      ),
    );
  });

  test('a random file is rejected', () async {
    await expectLater(
      codec.decode(utf8.encode('{"hello":1}'), 'x'),
      throwsA(
        isA<BackupException>().having(
          (e) => e.error,
          'error',
          BackupError.invalidFile,
        ),
      ),
    );
    await expectLater(
      codec.decode([0, 1, 2], 'x'),
      throwsA(
        isA<BackupException>().having(
          (e) => e.error,
          'error',
          BackupError.invalidFile,
        ),
      ),
    );
  });
}
