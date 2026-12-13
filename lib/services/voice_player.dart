import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class VoicePlayer {
  /// Completes once the line has been said, or cut short by the next one or
  /// by [stop].
  Future<void> say(String asset);
  Future<void> stop();
  Future<void> dispose();
}

class AudioVoicePlayer implements VoicePlayer {
  AudioVoicePlayer() {
    _done = _player.onPlayerComplete.listen((_) => _finish());
  }

  final _player = AudioPlayer();
  late final StreamSubscription<void> _done;
  Completer<void>? _saying;

  // Asking Android for the audio focus would make the ambient sound service
  // believe another app took over, and stop the sound under the voice.
  static final _noFocus = AudioContext(
    android: const AudioContextAndroid(audioFocus: AndroidAudioFocus.none),
  );

  @override
  Future<void> say(String asset) async {
    await stop();
    final saying = _saying = Completer<void>();
    try {
      await _player.play(
        AssetSource(asset),
        ctx: !kIsWeb && defaultTargetPlatform == TargetPlatform.android
            ? _noFocus
            : null,
      );
    } on Object catch (error) {
      // A guide without its voice still shows and vibrates every step.
      debugPrint('voice: $error');
      _finish();
    }
    return saying.future;
  }

  void _finish() {
    final saying = _saying;
    _saying = null;
    if (saying != null && !saying.isCompleted) saying.complete();
  }

  @override
  Future<void> stop() async {
    _finish();
    await _player.stop();
  }

  @override
  Future<void> dispose() async {
    _finish();
    await _done.cancel();
    await _player.dispose();
  }
}

final voicePlayerProvider = Provider<VoicePlayer>((ref) {
  final player = AudioVoicePlayer();
  ref.onDispose(player.dispose);
  return player;
});
