import 'dart:js_interop';

import 'package:audioplayers/audioplayers.dart';
import 'package:cross_file/cross_file.dart';
import 'package:flutter/foundation.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/services/media/media.dart';
import 'package:video_player/video_player.dart';
import 'package:web/web.dart' as web;

Future<PlayableMedia> makePlayable(MediaFile media) async {
  final url = web.URL.createObjectURL(
    web.Blob([media.bytes.toJS].toJS, web.BlobPropertyBag(type: media.mime)),
  );
  return PlayableMedia(url, () async => web.URL.revokeObjectURL(url));
}

Future<void> clearPlayableMedia() async {}

Source audioSource(PlayableMedia media) => UrlSource(media.location);

VideoPlayerController videoController(PlayableMedia media) =>
    VideoPlayerController.networkUrl(Uri.parse(media.location));

/// The browser recorders ignore the path and return an object URL.
Future<String> recordingPath(String extension) async => '';

Future<Uint8List> takeRecording(String location) async {
  try {
    return await XFile(location).readAsBytes();
  } finally {
    web.URL.revokeObjectURL(location);
  }
}
