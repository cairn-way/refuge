import 'dart:io';

import 'package:crypto/crypto.dart';
// The sqlite3 package pins the hash of every asset of its own release, so the
// download is checked against the version locked in pubspec.lock.
// ignore: implementation_imports
import 'package:sqlite3/src/hook/asset_hashes.dart';

const _wasm = 'sqlite3.wasm';

Future<void> main() async {
  await _downloadWasm(File('web/$_wasm'));
  await _compileWorker();
}

Future<void> _downloadWasm(File target) async {
  final expected = assetNameToSha256Hash[_wasm]!;
  if (target.existsSync() &&
      sha256.convert(target.readAsBytesSync()).toString() == expected) {
    return;
  }

  final url = Uri.https(
    'github.com',
    '/simolus3/sqlite3.dart/releases/download/$releaseTag/$_wasm',
  );
  final client = HttpClient();
  try {
    final response = await (await client.getUrl(url)).close();
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: url);
    }
    final bytes = await response.fold<List<int>>([], (a, b) => a..addAll(b));
    final actual = sha256.convert(bytes).toString();
    if (actual != expected) {
      throw StateError('$url: sha256 $actual, expected $expected');
    }
    target.writeAsBytesSync(bytes);
  } finally {
    client.close();
  }
}

Future<void> _compileWorker() async {
  final result = await Process.run(Platform.resolvedExecutable, [
    'compile',
    'js',
    '-O4',
    '--no-source-maps',
    '-o',
    'web/drift_worker.js',
    'tool/drift_worker.dart',
  ]);
  if (result.exitCode != 0) {
    stderr
      ..write(result.stdout)
      ..write(result.stderr);
    exit(result.exitCode);
  }
  File('web/drift_worker.js.deps').deleteSync();
}
