import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/breathing.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class BreathingGuide extends StatefulWidget {
  const BreathingGuide({
    super.key,
    required this.protocol,
    required this.onFinished,
  });

  final BreathingProtocol protocol;
  final ValueChanged<int> onFinished;

  @override
  State<BreathingGuide> createState() => _BreathingGuideState();
}

class _BreathingGuideState extends State<BreathingGuide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cycle = AnimationController(
    vsync: this,
    duration: widget.protocol.cycle,
  )..repeat();
  final _clock = Stopwatch()..start();
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_clock.elapsed >= widget.protocol.duration) {
        _finish();
      } else {
        setState(() {});
      }
    });
  }

  void _finish() {
    if (!_timer.isActive) return;
    _timer.cancel();
    _cycle.stop();
    _clock.stop();
    widget.onFinished(_clock.elapsed.inSeconds);
  }

  @override
  void dispose() {
    _timer.cancel();
    _cycle.dispose();
    super.dispose();
  }

  String _phaseLabel(AppLocalizations l10n, BreathKind kind) => switch (kind) {
    BreathKind.inhale => l10n.breatheIn,
    BreathKind.topUp => l10n.breatheInAgain,
    BreathKind.exhale => l10n.breatheOut,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final remaining = widget.protocol.duration - _clock.elapsed;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxSize = min(
                320.0,
                min(constraints.maxWidth, constraints.maxHeight) * 0.7,
              );
              return AnimatedBuilder(
                animation: _cycle,
                builder: (context, _) {
                  final (kind, progress) = widget.protocol.phaseAt(
                    _cycle.value * widget.protocol.cycleSeconds,
                  );
                  final volume = widget.protocol.lungVolume(kind, progress);
                  final size = maxSize * (0.4 + 0.6 * volume);
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox.square(
                        dimension: maxSize,
                        child: Center(
                          child: Container(
                            width: size,
                            height: size,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: theme.colorScheme.primaryContainer,
                              border: Border.all(
                                color: theme.colorScheme.primary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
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
