import 'dart:async';
import 'dart:math';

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

/// Two players take turns and cross-fade, because a player that loops on its
/// own goes back to the start after the end and leaves a gap of silence.
class AudioLoopPlayer implements LoopPlayer {
  static const crossfade = Duration(seconds: 3);
  static const _margin = Duration(milliseconds: 500);
  static const _step = Duration(milliseconds: 50);

  var _current = AudioPlayer();
  var _next = AudioPlayer();
  String? _asset;
  Duration? _length;
  double _volume = 1;
  Timer? _handoff;
  Timer? _fade;
  final _fading = Stopwatch();
  var _generation = 0;

  // The playback service asks Android for the audio focus, so that it knows
  // when another app takes the sound. The player must not ask a second time.
  static final _focusLeftToService = AudioContext(
    android: const AudioContextAndroid(audioFocus: AndroidAudioFocus.none),
  );

  bool get _crossfading => _fading.elapsedTicks > 0 || _fading.isRunning;

  @override
  Future<void> play(String asset, double volume) async {
    await stop();
    final generation = _generation;
    _asset = asset;
    _volume = volume;
    for (final player in [_current, _next]) {
      if (_onAndroid) await player.setAudioContext(_focusLeftToService);
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setSource(AssetSource(asset));
    }
    final length = await _current.getDuration();
    if (generation != _generation) return;
    if (length == null || length < crossfade * 3) {
      _length = null;
      await _current.setReleaseMode(ReleaseMode.loop);
    } else {
      _length = length;
    }
    await _current.setVolume(volume);
    await _current.resume();
    _schedule(Duration.zero);
  }

  void _schedule(Duration position) {
    _handoff?.cancel();
    final length = _length;
    if (length == null) return;
    var wait = length - crossfade - _margin - position;
    if (wait.isNegative) wait = Duration.zero;
    _handoff = Timer(wait, _handOver);
  }

  Future<void> _handOver() async {
    final generation = _generation;
    await _next.setVolume(0);
    await _next.resume();
    if (generation != _generation) return;
    _fading
      ..reset()
      ..start();
    _fade = Timer.periodic(_step, (_) => _stepFade());
  }

  Future<void> _stepFade() async {
    final generation = _generation;
    final progress = _fading.elapsedMicroseconds / crossfade.inMicroseconds;
    if (progress < 1) return _applyVolumes(progress);
    _fade?.cancel();
    _fading
      ..stop()
      ..reset();
    final outgoing = _current;
    _current = _next;
    _next = outgoing;
    await _current.setVolume(_volume);
    await outgoing.stop();
    if (generation == _generation) _schedule(crossfade);
  }

  // Equal power, so that the two noises do not dip in the middle.
  Future<void> _applyVolumes(double progress) async {
    await _current.setVolume(_volume * cos(progress * pi / 2));
    await _next.setVolume(_volume * sin(progress * pi / 2));
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    if (_crossfading) {
      await _applyVolumes(
        _fading.elapsedMicroseconds / crossfade.inMicroseconds,
      );
    } else {
      await _current.setVolume(volume);
    }
  }

  @override
  Future<void> pause() async {
    _handoff?.cancel();
    _fade?.cancel();
    _fading.stop();
    await _current.pause();
    if (_crossfading) await _next.pause();
  }

  @override
  Future<void> resume() async {
    if (_asset == null) return;
    if (_crossfading) {
      _fade?.cancel();
      await _current.resume();
      await _next.resume();
      _fading.start();
      _fade = Timer.periodic(_step, (_) => _stepFade());
    } else {
      await _current.resume();
      _schedule(await _current.getCurrentPosition() ?? Duration.zero);
    }
  }

  @override
  Future<void> stop() async {
    _generation++;
    _asset = null;
    _handoff?.cancel();
    _fade?.cancel();
    _fading
      ..stop()
      ..reset();
    await _current.stop();
    await _next.stop();
  }

  @override
  Future<void> dispose() async {
    _handoff?.cancel();
    _fade?.cancel();
    await _current.dispose();
    await _next.dispose();
  }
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
