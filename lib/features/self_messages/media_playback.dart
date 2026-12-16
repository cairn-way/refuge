import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/media/media.dart';
import 'package:video_player/video_player.dart';

/// Plays a recorded message. Nothing starts before a tap, so that the phone
/// does not talk out loud on its own.
class MediaPlayback extends StatelessWidget {
  const MediaPlayback({
    super.key,
    required this.media,
    this.seconds,
    this.color,
  });

  final MediaFile media;

  /// The length shown before the player has read the file.
  final int? seconds;

  /// The colour of the controls, for the dark crisis screens.
  final Color? color;

  @override
  Widget build(BuildContext context) => media.mime.startsWith('video/')
      ? canPlayVideo
            ? _VideoPlayback(media: media, color: color)
            : Text(
                AppLocalizations.of(context).videoUnavailable,
                style: TextStyle(color: color),
              )
      : _AudioPlayback(media: media, seconds: seconds, color: color);
}

String _clock(Duration d) =>
    '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

class _AudioPlayback extends StatefulWidget {
  const _AudioPlayback({required this.media, this.seconds, this.color});

  final MediaFile media;
  final int? seconds;
  final Color? color;

  @override
  State<_AudioPlayback> createState() => _AudioPlaybackState();
}

class _AudioPlaybackState extends State<_AudioPlayback> {
  final _player = AudioPlayer();
  final _subscriptions = <StreamSubscription<Object?>>[];
  PlayableMedia? _playable;
  var _state = PlayerState.stopped;
  var _position = Duration.zero;
  late var _duration = Duration(seconds: widget.seconds ?? 0);

  // Without the audio focus, an ambient sound keeps playing under the voice.
  static final _noFocus = AudioContext(
    android: const AudioContextAndroid(audioFocus: AndroidAudioFocus.none),
  );

  @override
  void initState() {
    super.initState();
    _subscriptions.addAll([
      _player.onPlayerStateChanged.listen((s) => setState(() => _state = s)),
      _player.onPositionChanged.listen((p) => setState(() => _position = p)),
      _player.onDurationChanged.listen((d) => setState(() => _duration = d)),
      _player.onPlayerComplete.listen(
        (_) => setState(() => _position = Duration.zero),
      ),
    ]);
  }

  @override
  void dispose() {
    for (final s in _subscriptions) {
      s.cancel();
    }
    _player.dispose().whenComplete(() => _playable?.release());
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_state == PlayerState.playing) return _player.pause();
    if (_state == PlayerState.paused) return _player.resume();
    final playable = _playable ??= await makePlayable(widget.media);
    await _player.play(
      audioSource(playable),
      ctx: !kIsWeb && defaultTargetPlatform == TargetPlatform.android
          ? _noFocus
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final playing = _state == PlayerState.playing;
    final total = _duration.inMilliseconds;
    return Row(
      children: [
        IconButton.filledTonal(
          iconSize: 40,
          tooltip: playing ? l10n.pause : l10n.play,
          icon: Icon(playing ? Icons.pause : Icons.play_arrow),
          onPressed: _toggle,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: LinearProgressIndicator(
            value: total == 0 ? 0 : _position.inMilliseconds / total,
            color: widget.color,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          '${_clock(_position)} / ${_clock(_duration)}',
          style: TextStyle(color: widget.color),
        ),
      ],
    );
  }
}

class _VideoPlayback extends StatefulWidget {
  const _VideoPlayback({required this.media, this.color});

  final MediaFile media;
  final Color? color;

  @override
  State<_VideoPlayback> createState() => _VideoPlaybackState();
}

class _VideoPlaybackState extends State<_VideoPlayback> {
  PlayableMedia? _playable;
  VideoPlayerController? _controller;
  Object? _error;
  var _disposed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final playable = _playable = await makePlayable(widget.media);
      final controller = videoController(playable);
      await controller.initialize();
      if (_disposed) {
        await controller.dispose();
        await playable.release();
        return;
      }
      controller.addListener(_changed);
      setState(() => _controller = controller);
    } catch (error) {
      await _playable?.release();
      if (!_disposed) setState(() => _error = error);
    }
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _disposed = true;
    final controller = _controller;
    final playable = _playable;
    if (controller != null && playable != null) {
      controller.removeListener(_changed);
      controller.dispose().whenComplete(playable.release);
    }
    super.dispose();
  }

  void _toggle() {
    final controller = _controller!;
    final value = controller.value;
    if (value.isPlaying) {
      controller.pause();
    } else {
      if (value.position >= value.duration) controller.seekTo(Duration.zero);
      controller.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_error case final error?) {
      return Text(
        l10n.recordingFailed('$error'),
        style: TextStyle(color: widget.color),
      );
    }
    final controller = _controller;
    if (controller == null) {
      return const AspectRatio(
        aspectRatio: 3 / 4,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final value = controller.value;
    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.6,
          ),
          child: AspectRatio(
            aspectRatio: value.aspectRatio,
            child: GestureDetector(
              onTap: _toggle,
              child: VideoPlayer(controller),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            IconButton.filledTonal(
              iconSize: 40,
              tooltip: value.isPlaying ? l10n.pause : l10n.play,
              icon: Icon(value.isPlaying ? Icons.pause : Icons.play_arrow),
              onPressed: _toggle,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: VideoProgressIndicator(
                controller,
                allowScrubbing: true,
                colors: VideoProgressColors(
                  playedColor:
                      widget.color ?? Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              '${_clock(value.position)} / ${_clock(value.duration)}',
              style: TextStyle(color: widget.color),
            ),
          ],
        ),
      ],
    );
  }
}
