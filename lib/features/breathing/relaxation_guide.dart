import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/relaxation.dart';
import 'package:refuge/features/breathing/haptic_cue.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class RelaxationGuide extends StatefulWidget {
  const RelaxationGuide({
    super.key,
    required this.protocol,
    required this.vibrate,
    required this.onFinished,
  });

  final RelaxationProtocol protocol;
  final bool vibrate;
  final ValueChanged<int> onFinished;

  @override
  State<RelaxationGuide> createState() => _RelaxationGuideState();
}

class _RelaxationGuideState extends State<RelaxationGuide>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  var _elapsed = Duration.zero;
  late RelaxationMoment? _moment = widget.protocol.momentAt(0);
  final _cue = HapticCue();

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick)..start();
  }

  void _tick(Duration elapsed) {
    final moment = widget.protocol.momentAt(elapsed.inMilliseconds / 1000);
    _elapsed = elapsed;
    if (moment == null) return _finish();
    if (widget.vibrate && moment.phase != _moment?.phase) {
      moment.phase == MusclePhase.tense ? _cue.once() : _cue.twice();
    }
    setState(() => _moment = moment);
  }

  void _finish() {
    if (!_ticker.isActive) return;
    _ticker.stop();
    widget.onFinished(_elapsed.inSeconds);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _cue.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final moment = _moment;
    if (moment == null) return const SizedBox.shrink();
    final protocol = widget.protocol;
    final group = protocol.groups[moment.group];
    final tensing = moment.phase == MusclePhase.tense;
    final phaseLength = tensing
        ? protocol.tenseSeconds
        : protocol.releaseSeconds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.muscleGroupOf(moment.group + 1, protocol.groups.length),
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  group.name.of(context),
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    tensing ? l10n.tenseNow : l10n.releaseNow,
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: tensing
                          ? theme.colorScheme.primary
                          : theme.colorScheme.tertiary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  tensing ? group.howToTense.of(context) : l10n.releaseHint,
                  style: theme.textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: MediaQuery.disableAnimationsOf(context)
                      ? ExcludeSemantics(
                          child: Text(
                            '${moment.left.ceil()}',
                            style: theme.textTheme.displaySmall,
                          ),
                        )
                      : LinearProgressIndicator(
                          value: 1 - moment.left / phaseLength,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(4),
                        ),
                ),
              ],
            ),
          ),
        ),
        Text(
          l10n.timeLeft(formatCountdown(protocol.duration - _elapsed)),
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
