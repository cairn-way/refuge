import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:refuge/content/voice.dart';

const _repository = 'https://huggingface.co/rhasspy/piper-voices/resolve/main';

const _voices = {
  'fr': (
    path: 'fr/fr_FR/siwis/medium/fr_FR-siwis-medium',
    onnx: 'b1d946fd68d0347155fa59bce0a018924abbef3c1561181db45ca463d83963ef',
    json: '3b3efdbcdcae930c40d8255527170ec5c87bf05e510b67f53d75fd028df40f43',
  ),
  'en': (
    path: 'en/en_GB/alba/medium/en_GB-alba-medium',
    onnx: '1f9da809b6da1ef4190bb5dd6cce4f4af803274539e9cf9e0693085150bac3d7',
    json: 'ed4b1f015a8aae5eb26d4bdeed7b712c660f5698a0dd954aa6df9c8be60b900b',
  ),
};

final _cache = Directory('.dart_tool/piper');

// Piper leaves silence around each line, which would delay the short cues.
const _trimStart = 'silenceremove=start_periods=1:start_threshold=-50dB';

/// Records every line of lib/content/voice.dart, or only the lines named on
/// the command line. Needs piper (pipx install piper-tts) and ffmpeg.
Future<void> main(List<String> args) async {
  final unknown = args.where((a) => !voiceLines.containsKey(a));
  if (unknown.isNotEmpty) {
    stderr.writeln('Unknown lines: ${unknown.join(', ')}');
    exit(64);
  }
  final lines = args.isEmpty ? voiceLines.keys : args;
  _cache.createSync(recursive: true);
  for (final language in voiceLanguages) {
    final model = await _model(language);
    for (final line in lines) {
      final (fr, en) = voiceLines[line]!;
      await _record(
        model,
        language == 'fr' ? fr : en,
        voiceAsset(line, language),
      );
    }
    if (args.isEmpty) _removeStale(language);
  }
}

Future<String> _model(String language) async {
  final voice = _voices[language]!;
  final name = voice.path.split('/').last;
  final onnx = File('${_cache.path}/$name.onnx');
  await _download('$_repository/${voice.path}.onnx', onnx, voice.onnx);
  await _download(
    '$_repository/${voice.path}.onnx.json',
    File('${onnx.path}.json'),
    voice.json,
  );
  return onnx.path;
}

Future<void> _download(String url, File target, String expected) async {
  if (target.existsSync() &&
      sha256.convert(target.readAsBytesSync()).toString() == expected) {
    return;
  }
  final client = HttpClient();
  try {
    final response = await (await client.getUrl(Uri.parse(url))).close();
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: Uri.parse(url));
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

Future<void> _record(String model, String text, String asset) async {
  final wav = '${_cache.path}/line.wav';
  final piper = await Process.start('piper', [
    '-m',
    model,
    '-f',
    wav,
    // Slower than the voice's natural pace, which sounds hurried for a
    // relaxation exercise.
    '--length-scale',
    '1.15',
    '--sentence-silence',
    '0.4',
  ]);
  piper.stdin.writeln(text);
  await piper.stdin.close();
  await _check('piper', piper);

  final target = File('assets/$asset')..parent.createSync(recursive: true);
  await _check(
    'ffmpeg',
    await Process.start('ffmpeg', [
      '-y',
      '-loglevel',
      'error',
      '-i',
      wav,
      '-af',
      [
        _trimStart,
        'areverse',
        _trimStart,
        'areverse',
        'loudnorm=I=-18:TP=-2:LRA=7',
      ].join(','),
      '-ar',
      '22050',
      '-ac',
      '1',
      '-c:a',
      'libvorbis',
      '-q:a',
      '4',
      '-map_metadata',
      '-1',
      target.path,
    ]),
  );
  stdout.writeln(target.path);
}

Future<void> _check(String name, Process process) async {
  final err = process.stderr.toList();
  await process.stdout.drain<void>();
  if (await process.exitCode != 0) {
    stderr.add((await err).expand((b) => b).toList());
    throw ProcessException(name, const [], 'failed');
  }
}

void _removeStale(String language) {
  final folder = Directory('assets/voice/$language');
  for (final file in folder.listSync().whereType<File>()) {
    final line = file.uri.pathSegments.last.replaceAll('.ogg', '');
    if (!voiceLines.containsKey(line)) file.deleteSync();
  }
}
