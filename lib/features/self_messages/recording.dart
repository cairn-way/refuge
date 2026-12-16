import 'dart:async';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:record/record.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/media/media.dart';

const audioLimit = Duration(minutes: 3);

/// Kept short: every recording sits in the database and in each backup.
const videoLimit = Duration(minutes: 1);

class Recording {
  const Recording({
    required this.mime,
    required this.bytes,
    required this.seconds,
  });

  final String mime;
  final Uint8List bytes;
  final int seconds;

  MediaFile mediaFor(String id) => MediaFile(id: id, mime: mime, bytes: bytes);
}

String _clock(Duration d) =>
    '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

class AudioRecorderButton extends StatefulWidget {
  const AudioRecorderButton({
    super.key,
    required this.onRecorded,
    this.again = false,
  });

  final ValueChanged<Recording> onRecorded;

  /// A recording already exists and would be replaced.
  final bool again;

  @override
  State<AudioRecorderButton> createState() => _AudioRecorderButtonState();
}

class _AudioRecorderButtonState extends State<AudioRecorderButton> {
  final _recorder = AudioRecorder();
  final _watch = Stopwatch();
  Timer? _ticker;
  String? _mime;
  String? _error;

  bool get _recording => _ticker != null;

  @override
  void dispose() {
    _ticker?.cancel();
    if (_recording) _recorder.cancel();
    _recorder.dispose();
    super.dispose();
  }

  Future<(AudioEncoder, String)> _format() async {
    for (final format in [
      (AudioEncoder.aacLc, 'audio/mp4'),
      (AudioEncoder.opus, 'audio/webm'),
      (AudioEncoder.wav, 'audio/wav'),
    ]) {
      if (await _recorder.isEncoderSupported(format.$1)) return format;
    }
    return (AudioEncoder.aacLc, 'audio/mp4');
  }

  Future<void> _start() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _error = null);
    try {
      if (!await _recorder.hasPermission()) {
        setState(() => _error = l10n.microphoneDenied);
        return;
      }
      final (encoder, mime) = await _format();
      await _recorder.start(
        RecordConfig(encoder: encoder, numChannels: 1, bitRate: 64000),
        path: await recordingPath(extensionFor(mime)),
      );
      _mime = mime;
      _watch
        ..reset()
        ..start();
      setState(() {
        _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
          if (_watch.elapsed >= audioLimit) {
            _stop();
          } else {
            setState(() {});
          }
        });
      });
    } catch (error) {
      if (mounted) setState(() => _error = l10n.recordingFailed('$error'));
    }
  }

  Future<void> _stop() async {
    final l10n = AppLocalizations.of(context);
    _ticker?.cancel();
    _watch.stop();
    setState(() => _ticker = null);
    try {
      final location = await _recorder.stop();
      if (location == null) throw StateError('no recording');
      final bytes = await takeRecording(location);
      widget.onRecorded(
        Recording(
          mime: _mime!,
          bytes: bytes,
          seconds: _watch.elapsed.inSeconds,
        ),
      );
    } catch (error) {
      if (mounted) setState(() => _error = l10n.recordingFailed('$error'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_recording)
          Row(
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: theme.colorScheme.error,
                  foregroundColor: theme.colorScheme.onError,
                ),
                onPressed: _stop,
                icon: const Icon(Icons.stop),
                label: Text(l10n.stopRecording),
              ),
              const SizedBox(width: 16),
              Text('${_clock(_watch.elapsed)} / ${_clock(audioLimit)}'),
            ],
          )
        else
          OutlinedButton.icon(
            onPressed: _start,
            icon: const Icon(Icons.mic_none),
            label: Text(widget.again ? l10n.recordAgain : l10n.addAudioMessage),
          ),
        const SizedBox(height: 8),
        Text(
          _error ?? l10n.recordLimit(audioLimit.inMinutes),
          style: theme.textTheme.bodySmall?.copyWith(
            color: _error == null ? null : theme.colorScheme.error,
          ),
        ),
      ],
    );
  }
}

/// Closes with the [Recording], or with nothing.
class VideoRecorderPage extends StatefulWidget {
  const VideoRecorderPage({super.key});

  @override
  State<VideoRecorderPage> createState() => _VideoRecorderPageState();
}

class _VideoRecorderPageState extends State<VideoRecorderPage> {
  List<CameraDescription> _cameras = const [];
  CameraController? _controller;
  final _watch = Stopwatch();
  Timer? _ticker;
  String? _error;
  var _busy = false;

  bool get _recording => _ticker != null;

  @override
  void initState() {
    super.initState();
    _setUp();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _setUp() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (mounted) {
          setState(() => _error = AppLocalizations.of(context).noCamera);
        }
        return;
      }
      await _use(
        _cameras.firstWhere(
          (c) => c.lensDirection == CameraLensDirection.front,
          orElse: () => _cameras.first,
        ),
      );
    } catch (error) {
      _fail(error);
    }
  }

  Future<void> _use(CameraDescription camera) async {
    final previous = _controller;
    setState(() => _controller = null);
    await previous?.dispose();
    final controller = CameraController(camera, ResolutionPreset.medium);
    try {
      await controller.initialize();
    } catch (error) {
      await controller.dispose();
      _fail(error);
      return;
    }
    if (!mounted) {
      await controller.dispose();
      return;
    }
    setState(() => _controller = controller);
  }

  void _fail(Object error) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final denied =
        error is CameraException &&
        const {
          'CameraAccessDenied',
          'CameraAccessDeniedWithoutPrompt',
          'CameraAccessRestricted',
          'AudioAccessDenied',
          'AudioAccessDeniedWithoutPrompt',
          'AudioAccessRestricted',
          'permissionDenied',
        }.contains(error.code);
    setState(
      () =>
          _error = denied ? l10n.cameraDenied : l10n.recordingFailed('$error'),
    );
  }

  Future<void> _switch() async {
    final current = _controller?.description;
    if (current == null || _cameras.length < 2) return;
    await _use(_cameras[(_cameras.indexOf(current) + 1) % _cameras.length]);
  }

  Future<void> _start() async {
    final controller = _controller!;
    try {
      await controller.startVideoRecording();
    } catch (error) {
      _fail(error);
      return;
    }
    _watch
      ..reset()
      ..start();
    setState(() {
      _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
        if (_watch.elapsed >= videoLimit) {
          _stop();
        } else {
          setState(() {});
        }
      });
    });
  }

  Future<void> _stop() async {
    if (_busy) return;
    _busy = true;
    _ticker?.cancel();
    _watch.stop();
    setState(() => _ticker = null);
    final navigator = Navigator.of(context);
    try {
      final file = await _controller!.stopVideoRecording();
      final mime = file.mimeType ?? _mimeOf(file.name);
      final bytes = await takeRecording(file.path);
      navigator.pop(
        Recording(mime: mime, bytes: bytes, seconds: _watch.elapsed.inSeconds),
      );
    } catch (error) {
      _busy = false;
      _fail(error);
    }
  }

  static String _mimeOf(String name) => switch (name.split('.').last) {
    'webm' => 'video/webm',
    'mov' => 'video/quicktime',
    _ => 'video/mp4',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = _controller;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(l10n.videoMessage),
        actions: [
          if (_cameras.length > 1 && !_recording)
            IconButton(
              tooltip: l10n.switchCamera,
              icon: const Icon(Icons.cameraswitch_outlined),
              onPressed: _switch,
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: switch ((_error, controller)) {
                  (final error?, _) => Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      error,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  (null, final controller?)
                      when controller.value.isInitialized =>
                    CameraPreview(controller),
                  _ => const CircularProgressIndicator(),
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    _recording
                        ? '${_clock(_watch.elapsed)} / ${_clock(videoLimit)}'
                        : l10n.recordLimit(videoLimit.inMinutes),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  IconButton(
                    iconSize: 72,
                    tooltip: _recording ? l10n.stopRecording : l10n.film,
                    color: Colors.red,
                    icon: Icon(
                      _recording
                          ? Icons.stop_circle
                          : Icons.radio_button_checked,
                    ),
                    onPressed:
                        _error != null ||
                            controller == null ||
                            !controller.value.isInitialized
                        ? null
                        : _recording
                        ? _stop
                        : _start,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
