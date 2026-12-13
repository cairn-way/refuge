import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:refuge/content/sounds.dart';

bool get _onAndroid =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

abstract interface class LoopPlayer {
  Future<void> play(String asset, double volume);
  Future<void> setVolume(double volume);
  Future<void> pause();
  Future<void> resume();
  Future<void> stop();
  Future<void> dispose();
}

class AudioLoopPlayer implements LoopPlayer {
  final _player = AudioPlayer();

  // The playback service asks Android for the audio focus, so that it knows
  // when another app takes the sound. The player must not ask a second time.
  static final _focusLeftToService = AudioContext(
    android: const AudioContextAndroid(audioFocus: AndroidAudioFocus.none),
  );

  @override
  Future<void> play(String asset, double volume) async {
    await _player.stop();
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(
      AssetSource(asset),
      volume: volume,
      ctx: _onAndroid ? _focusLeftToService : null,
    );
  }

  @override
  Future<void> setVolume(double volume) => _player.setVolume(volume);

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> resume() => _player.resume();

  @override
  Future<void> stop() => _player.stop();

  @override
  Future<void> dispose() => _player.dispose();
}

final loopPlayerProvider = Provider<LoopPlayer>((ref) {
  final player = AudioLoopPlayer();
  ref.onDispose(player.dispose);
  return player;
});

/// What the notification of a playing sound says. [title] is also the name
/// of its channel in the system settings.
typedef PlaybackNotice = ({String title, String text, String stopLabel});

/// What the system asks of a playing sound. A call pauses it until it is over.
/// The notification button, unplugged headphones and another app that starts
/// playing stop it.
enum PlaybackRequest { pause, resume, stop }

/// Android stops an app that plays with its screen off, unless a service says
/// in a notification that it is playing.
abstract interface class BackgroundPlayback {
  Future<void> start(PlaybackNotice notice);
  Future<void> stop();
  void onRequest(void Function(PlaybackRequest request)? handle);
}

class NoBackgroundPlayback implements BackgroundPlayback {
  const NoBackgroundPlayback();

  @override
  Future<void> start(PlaybackNotice notice) async {}

  @override
  Future<void> stop() async {}

  @override
  void onRequest(void Function(PlaybackRequest request)? handle) {}
}

class AndroidBackgroundPlayback implements BackgroundPlayback {
  static const _channel = MethodChannel('io.github.cairn_way.refuge/playback');

  @override
  Future<void> start(PlaybackNotice notice) => _call('start', {
    'title': notice.title,
    'text': notice.text,
    'stopLabel': notice.stopLabel,
  });

  @override
  Future<void> stop() => _call('stop');

  @override
  void onRequest(void Function(PlaybackRequest request)? handle) {
    _channel.setMethodCallHandler(
      handle == null
          ? null
          : (call) async {
              final request = PlaybackRequest.values.asNameMap()[call.method];
              if (request != null) handle(request);
            },
    );
  }

  Future<void> _call(String method, [Map<String, String>? arguments]) async {
    try {
      await _channel.invokeMethod<void>(method, arguments);
    } on PlatformException {
      // Android refused the service: the sound still plays for as long as
      // the app is on screen.
    } on MissingPluginException {
      // Same when the activity is not there to answer.
    }
  }
}

final backgroundPlaybackProvider = Provider<BackgroundPlayback>(
  (_) =>
      _onAndroid ? AndroidBackgroundPlayback() : const NoBackgroundPlayback(),
);

class SoundState {
  const SoundState({
    this.playing,
    this.volume = 0.6,
    this.stopAt,
    this.timerMinutes,
  });

  final AmbientSound? playing;
  final double volume;
  final DateTime? stopAt;
  final int? timerMinutes;

  SoundState copyWith({
    AmbientSound? Function()? playing,
    double? volume,
    DateTime? Function()? stopAt,
    int? Function()? timerMinutes,
  }) => SoundState(
    playing: playing == null ? this.playing : playing(),
    volume: volume ?? this.volume,
    stopAt: stopAt == null ? this.stopAt : stopAt(),
    timerMinutes: timerMinutes == null ? this.timerMinutes : timerMinutes(),
  );
}

class SoundController extends Notifier<SoundState> {
  static const fadeOut = Duration(seconds: 10);

  Timer? _timer;

  @override
  SoundState build() {
    final background = ref.read(backgroundPlaybackProvider)..onRequest(_obey);
    ref.onDispose(() {
      _timer?.cancel();
      background.onRequest(null);
    });
    return const SoundState();
  }

  Future<void> _obey(PlaybackRequest request) async {
    switch (request) {
      case PlaybackRequest.pause:
        await _player.pause();
      case PlaybackRequest.resume:
        if (state.playing != null) await _player.resume();
      case PlaybackRequest.stop:
        await stop();
    }
  }

  LoopPlayer get _player => ref.read(loopPlayerProvider);

  BackgroundPlayback get _background => ref.read(backgroundPlaybackProvider);

  Future<void> toggle(AmbientSound sound, PlaybackNotice notice) async {
    if (state.playing?.id == sound.id) return stop();
    state = state.copyWith(playing: () => sound);
    await _player.play(sound.asset, state.volume);
    await _background.start(notice);
  }

  Future<void> setVolume(double volume) async {
    state = state.copyWith(volume: volume);
    if (state.playing != null) await _player.setVolume(volume);
  }

  void setTimer(int? minutes) {
    _timer?.cancel();
    if (minutes == null) {
      state = state.copyWith(stopAt: () => null, timerMinutes: () => null);
      return;
    }
    final stopAt = clock.now().add(Duration(minutes: minutes));
    state = state.copyWith(stopAt: () => stopAt, timerMinutes: () => minutes);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  Future<void> _tick() async {
    final stopAt = state.stopAt;
    if (stopAt == null || state.playing == null) return;
    final left = stopAt.difference(clock.now());
    if (left <= Duration.zero) {
      await stop();
    } else if (left < fadeOut) {
      await _player.setVolume(
        state.volume * left.inMilliseconds / fadeOut.inMilliseconds,
      );
    }
  }

  Future<void> stop() async {
    _timer?.cancel();
    state = state.copyWith(
      playing: () => null,
      stopAt: () => null,
      timerMinutes: () => null,
    );
    await _player.stop();
    await _background.stop();
  }
}

final soundControllerProvider = NotifierProvider<SoundController, SoundState>(
  SoundController.new,
);
