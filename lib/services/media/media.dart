import 'package:flutter/foundation.dart';

export 'native.dart' if (dart.library.js_interop) 'web.dart';

/// The camera plugin films only on these platforms.
bool get canRecordVideo =>
    kIsWeb ||
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS;

/// video_player has no Linux or Windows version. The one plugin that adds
/// them ships a closed-source library.
bool get canPlayVideo =>
    canRecordVideo || defaultTargetPlatform == TargetPlatform.macOS;

String extensionFor(String mime) => switch (mime.split(';').first) {
  'audio/mp4' || 'audio/aac' => 'm4a',
  'audio/webm' || 'video/webm' => 'webm',
  'audio/ogg' => 'ogg',
  'audio/wav' => 'wav',
  'video/quicktime' => 'mov',
  _ => 'mp4',
};

/// A recording made playable: a file in the cache folder, or an object URL
/// on the web. [release] takes it away.
class PlayableMedia {
  const PlayableMedia(this.location, this.release);

  final String location;
  final Future<void> Function() release;
}
