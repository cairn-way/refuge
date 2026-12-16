import 'dart:io';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/services/media/media.dart';
import 'package:video_player/video_player.dart';

// The players read files only. A recording is written out of the encrypted
// database for as long as it plays, in the app's own cache.
Future<Directory> _folder() async =>
    Directory(p.join((await getTemporaryDirectory()).path, 'refuge-media'));

final _random = Random.secure();

Future<PlayableMedia> makePlayable(MediaFile media) async {
  final folder = await _folder();
  await folder.create(recursive: true);
  final file = File(
    p.join(
      folder.path,
      '${_random.nextInt(1 << 32)}.${extensionFor(media.mime)}',
    ),
  );
  await file.writeAsBytes(media.bytes, flush: true);
  return PlayableMedia(file.path, () async {
    if (await file.exists()) await file.delete();
  });
}

/// Removes what a crash left behind.
Future<void> clearPlayableMedia() async {
  try {
    final folder = await _folder();
    if (await folder.exists()) await folder.delete(recursive: true);
  } catch (error) {
    debugPrint('media: $error');
  }
}

Source audioSource(PlayableMedia media) => DeviceFileSource(media.location);

VideoPlayerController videoController(PlayableMedia media) =>
    VideoPlayerController.file(File(media.location));

Future<String> recordingPath(String extension) async {
  final folder = await _folder();
  await folder.create(recursive: true);
  return p.join(
    folder.path,
    'recording-${_random.nextInt(1 << 32)}.$extension',
  );
}

/// Reads a finished recording, then deletes the file the plugin wrote.
Future<Uint8List> takeRecording(String location) async {
  final file = File(location);
  try {
    return await file.readAsBytes();
  } finally {
    if (await file.exists()) await file.delete();
  }
}
