import 'dart:async';
import 'dart:math';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/breathing.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/breathing/haptic_cue.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class BreathingGuide extends ConsumerStatefulWidget {
  const BreathingGuide({
    super.key,
    required this.protocol,
    required this.vibrate,
    this.say,
    required this.onFinished,
  });

  final BreathingProtocol protocol;
  final bool vibrate;

  /// Says a line of lib/content/voice.dart, when the voice is on.
  final ValueChanged<String>? say;
  final ValueChanged<int> onFinished;

  @override
  ConsumerState<BreathingGuide> createState() => _BreathingGuideState();
}

class _BreathingGuideState extends ConsumerState<BreathingGuide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ticker = AnimationController(
    vsync: this,
    duration: widget.protocol.cycle,
  )..repeat();
  final _clock = clock.stopwatch()..start();
  late final Timer _timer;
  final _cue = HapticCue();
  BreathKind? _cued;

  @override
  void initState() {
    super.initState();
    _ticker.addListener(_cuePhase);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_clock.elapsed >= widget.protocol.duration) {
        widget.say?.call('done');
        _finish();
      } else {
        setState(() {});
      }
    });
  }

  void _cuePhase() {
    final protocol = widget.protocol;
    final (kind, _) = protocol.phaseAt(_seconds % protocol.cycleSeconds);
    if (kind == _cued) return;
    _cued = kind;
    widget.say?.call(switch (kind) {
      BreathKind.inhale => 'breathe_in',
      BreathKind.topUp => 'breathe_in_again',
      BreathKind.exhale => 'breathe_out',
    });
    if (!widget.vibrate) return;
    kind == BreathKind.exhale ? _cue.twice() : _cue.once();
  }

  void _finish() {
    if (!_timer.isActive) return;
    _timer.cancel();
    _ticker.stop();
    _clock.stop();
    widget.onFinished(_clock.elapsed.inSeconds);
  }

  @override
  void dispose() {
    _timer.cancel();
    _ticker.dispose();
    _cue.dispose();
    super.dispose();
  }

  double get _seconds => _clock.elapsedMicroseconds / 1e6;

  String _phaseLabel(AppLocalizations l10n, BreathKind kind) => switch (kind) {
    BreathKind.inhale => l10n.breatheIn,
    BreathKind.topUp => l10n.breatheInAgain,
    BreathKind.exhale => l10n.breatheOut,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final protocol = widget.protocol;
    final remaining = protocol.duration - _clock.elapsed;
    final preferences =
        ref.watch(breathingPreferencesProvider).value ??
        const BreathingPreferences();
    final view = preferences.view;
    final still = MediaQuery.disableAnimationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        if (!still)
          Center(
            child: SegmentedButton<BreathingView>(
              segments: [
                ButtonSegment(
                  value: BreathingView.circle,
                  icon: const Icon(Icons.circle_outlined),
                  label: Text(l10n.breathingViewCircle),
                ),
                ButtonSegment(
                  value: BreathingView.wave,
                  icon: const Icon(Icons.show_chart),
                  label: Text(l10n.breathingViewWave),
                ),
              ],
              selected: {view},
              onSelectionChanged: (s) => ref
                  .read(breathingPreferencesProvider.notifier)
                  .save(preferences.copyWith(view: s.single)),
            ),
          ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxSize = min(
                320.0,
                min(constraints.maxWidth, constraints.maxHeight) * 0.7,
              );
              return AnimatedBuilder(
                animation: _ticker,
                builder: (context, _) {
                  final seconds = _seconds;
                  final inCycle = seconds % protocol.cycleSeconds;
                  final (kind, progress) = protocol.phaseAt(inCycle);
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (still)
                        _Countdown(
                          size: maxSize,
                          seconds: protocol.secondsLeftAt(inCycle).ceil(),
                        )
                      else
                        switch (view) {
                          BreathingView.circle => _Circle(
                            size: maxSize,
                            volume: protocol.lungVolume(kind, progress),
                          ),
                          BreathingView.wave => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: CustomPaint(
                              size: Size(constraints.maxWidth - 32, maxSize),
                              painter: _WavePainter(
                                protocol: protocol,
                                seconds: seconds,
                                colors: theme.colorScheme,
                              ),
                            ),
                          ),
                        },
                      const SizedBox(height: 24),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          _phaseLabel(l10n, kind),
                          style: theme.textTheme.headlineSmall,
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
        Text(
          l10n.timeLeft(formatCountdown(remaining)),
          style: theme.textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Center(
          child: FilledButton.tonal(
            onPressed: _finish,
            child: Text(l10n.finishNow),
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

/// Stands in for the moving figure when the system asks for no animation.
class _Countdown extends StatelessWidget {
  const _Countdown({required this.size, required this.seconds});

  final double size;
  final int seconds;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      width: size * 0.7,
      height: size * 0.7,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.primaryContainer,
        border: Border.all(color: colors.primary, width: 2),
      ),
      child: ExcludeSemantics(
        child: Text(
          '$seconds',
          style: theme.textTheme.displayMedium?.copyWith(
            color: colors.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.size, required this.volume});

  final double size;
  final double volume;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final diameter = size * (0.4 + 0.6 * volume);
    return SizedBox.square(
      dimension: size,
      child: Center(
        child: Container(
          width: diameter,
          height: diameter,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.primaryContainer,
            border: Border.all(color: colors.primary, width: 2),
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter({
    required this.protocol,
    required this.seconds,
    required this.colors,
  });

  final BreathingProtocol protocol;
  final double seconds;
  final ColorScheme colors;

  static const _cursor = 0.25;

  @override
  void paint(Canvas canvas, Size size) {
    final window = max(2 * protocol.cycleSeconds, 12.0);
    final pad = 12.0;
    final cursorX = size.width * _cursor;
    double yAt(double t) {
      final (kind, progress) = protocol.phaseAt(t % protocol.cycleSeconds);
      final volume = protocol.lungVolume(kind, progress);
      return pad + (1 - volume) * (size.height - 2 * pad);
    }

    double timeAt(double x) => seconds + (x - cursorX) / size.width * window;

    Path curve(double from, double to) {
      final path = Path()..moveTo(from, yAt(timeAt(from)));
      for (var x = from + 2; x < to; x += 2) {
        path.lineTo(x, yAt(timeAt(x)));
      }
      return path..lineTo(to, yAt(timeAt(to)));
    }

    final pastStart = seconds * size.width / window >= cursorX
        ? 0.0
        : cursorX - seconds * size.width / window;
    final past = curve(pastStart, cursorX);
    final future = curve(cursorX, size.width);

    canvas.drawPath(
      Path.from(past)
        ..lineTo(cursorX, size.height)
        ..lineTo(pastStart, size.height)
        ..close(),
      Paint()..color = colors.primaryContainer,
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      future,
      stroke..color = colors.primary.withValues(alpha: .35),
    );
    canvas.drawPath(past, stroke..color = colors.primary);
    canvas.drawLine(
      Offset(cursorX, 0),
      Offset(cursorX, size.height),
      Paint()
        ..color = colors.outlineVariant
        ..strokeWidth = 1,
    );
    final dot = Offset(cursorX, yAt(seconds));
    canvas.drawCircle(dot, 10, Paint()..color = colors.primary);
    canvas.drawCircle(dot, 4, Paint()..color = colors.onPrimary);
  }

  @override
  bool shouldRepaint(_WavePainter old) =>
      old.seconds != seconds ||
      old.protocol != protocol ||
      old.colors != colors;
}
