import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/breathing.dart';
import 'package:refuge/content/exercises.dart';
import 'package:refuge/content/relaxation.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/breathing/breathing_guide.dart';
import 'package:refuge/features/breathing/haptic_cue.dart';
import 'package:refuge/features/breathing/relaxation_guide.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

enum _Step { before, running, after }

class ExerciseSessionPage extends ConsumerStatefulWidget {
  const ExerciseSessionPage({super.key, required this.exercise});

  final SoothingExercise exercise;

  @override
  ConsumerState<ExerciseSessionPage> createState() =>
      _ExerciseSessionPageState();
}

class _ExerciseSessionPageState extends ConsumerState<ExerciseSessionPage> {
  var _step = _Step.before;
  int? _before;
  int? _after;
  var _seconds = 0;

  void _finished(int seconds) => setState(() {
    _seconds = seconds;
    _step = _Step.after;
  });

  Future<void> _save() async {
    await ref
        .read(breathingSessionsProvider.notifier)
        .save(
          BreathingSession(
            id: newId(),
            at: DateTime.now(),
            protocol: widget.exercise.id,
            seconds: _seconds,
            stressBefore: _before,
            stressAfter: _after,
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final preferences =
        ref.watch(breathingPreferencesProvider).value ??
        const BreathingPreferences();
    Widget stress(int? value, ValueChanged<int> onChanged) => ScaleSlider(
      label: l10n.stressNow,
      value: value,
      onChanged: onChanged,
      lowLabel: l10n.stressLow,
      highLabel: l10n.stressHigh,
    );
    return Scaffold(
      appBar: AppBar(title: Text(widget.exercise.name.of(context))),
      body: switch (_step) {
        _Step.before => PageBody(
          children: [
            Text(
              widget.exercise.instructions.of(context),
              style: theme.textTheme.bodyLarge,
            ),
            if (widget.exercise is BreathingProtocol &&
                MediaQuery.disableAnimationsOf(context)) ...[
              const SizedBox(height: 12),
              Text(l10n.stillGuideNote, style: theme.textTheme.bodyMedium),
            ],
            const SizedBox(height: 24),
            stress(_before, (v) => setState(() => _before = v)),
            if (deviceVibrates) ...[
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.vibrateCues),
                subtitle: Text(
                  widget.exercise is BreathingProtocol
                      ? l10n.vibrateCuesBreathing
                      : l10n.vibrateCuesRelaxation,
                ),
                value: preferences.vibrate,
                onChanged: (on) => ref
                    .read(breathingPreferencesProvider.notifier)
                    .save(preferences.copyWith(vibrate: on)),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => setState(() => _step = _Step.running),
              child: Text(l10n.start),
            ),
          ],
        ),
        _Step.running => KeepScreenOn(
          child: switch (widget.exercise) {
            final BreathingProtocol p => BreathingGuide(
              protocol: p,
              vibrate: preferences.vibrate,
              onFinished: _finished,
            ),
            final RelaxationProtocol p => RelaxationGuide(
              protocol: p,
              vibrate: preferences.vibrate,
              onFinished: _finished,
            ),
            _ => throw UnsupportedError(widget.exercise.id),
          },
        ),
        _Step.after => PageBody(
          children: [
            Text(
              l10n.sessionDone(_seconds ~/ 60, _seconds % 60),
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            stress(_after, (v) => setState(() => _after = v)),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: Text(l10n.save)),
          ],
        ),
      },
    );
  }
}
