import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:refuge/content/sounds.dart';

abstract interface class LoopPlayer {
  Future<void> play(String asset, double volume);
  Future<void> setVolume(double volume);
  Future<void> stop();
  Future<void> dispose();
}

class AudioLoopPlayer implements LoopPlayer {
  final _player = AudioPlayer();

  @override
  Future<void> play(String asset, double volume) async {
    await _player.stop();
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(AssetSource(asset), volume: volume);
  }

  @override
  Future<void> setVolume(double volume) => _player.setVolume(volume);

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
    ref.onDispose(() => _timer?.cancel());
    return const SoundState();
  }

  LoopPlayer get _player => ref.read(loopPlayerProvider);

  Future<void> toggle(AmbientSound sound) async {
    if (state.playing?.id == sound.id) return stop();
    state = state.copyWith(playing: () => sound);
    await _player.play(sound.asset, state.volume);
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
    final stopAt = DateTime.now().add(Duration(minutes: minutes));
    state = state.copyWith(stopAt: () => stopAt, timerMinutes: () => minutes);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  Future<void> _tick() async {
    final stopAt = state.stopAt;
    if (stopAt == null || state.playing == null) return;
    final left = stopAt.difference(DateTime.now());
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
  }
}

final soundControllerProvider = NotifierProvider<SoundController, SoundState>(
  SoundController.new,
);
