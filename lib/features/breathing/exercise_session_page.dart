import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/breathing.dart';
import 'package:refuge/content/exercises.dart';
import 'package:refuge/content/relaxation.dart';
import 'package:refuge/content/voice.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/breathing/breathing_guide.dart';
import 'package:refuge/features/breathing/haptic_cue.dart';
import 'package:refuge/features/breathing/relaxation_guide.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/voice_player.dart';
import 'package:refuge/ui/ui.dart';

enum _Step { before, listening, running, after }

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
  late final VoicePlayer _voice;

  @override
  void initState() {
    super.initState();
    _voice = ref.read(voicePlayerProvider);
  }

  bool get _speaks =>
      (ref.read(breathingPreferencesProvider).value ??
              const BreathingPreferences())
          .voice;

  Future<void> _say(String line) => _voice.say(
    voiceAsset(line, Localizations.localeOf(context).languageCode),
  );

  /// What the voice says before the clock starts. Muscle relaxation also
  /// names the first group, since each next group is named while the last one
  /// relaxes.
  List<String> get _introLines => [
    'intro_${widget.exercise.id}',
    if (widget.exercise case final RelaxationProtocol p)
      'tense_${p.groups.first.id}',
  ];

  Future<void> _begin() async {
    if (!_speaks) return setState(() => _step = _Step.running);
    setState(() => _step = _Step.listening);
    for (final line in _introLines) {
      if (!mounted || _step != _Step.listening) return;
      await _say(line);
    }
    _run();
  }

  void _run() {
    if (!mounted || _step != _Step.listening) return;
    setState(() => _step = _Step.running);
  }

  void _skipIntro() {
    _run();
    _voice.stop();
  }

  void _finished(int seconds) => setState(() {
    _seconds = seconds;
    _step = _Step.after;
  });

  @override
  void dispose() {
    _voice.stop();
    super.dispose();
  }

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
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.voiceCues),
              subtitle: Text(l10n.voiceCuesHint),
              value: preferences.voice,
              onChanged: (on) => ref
                  .read(breathingPreferencesProvider.notifier)
                  .save(preferences.copyWith(voice: on)),
            ),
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
            FilledButton(onPressed: _begin, child: Text(l10n.start)),
          ],
        ),
        _Step.listening => KeepScreenOn(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.record_voice_over_outlined, size: 48),
                const SizedBox(height: 16),
                Text(
                  l10n.listenToInstructions,
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                FilledButton.tonal(
                  onPressed: _skipIntro,
                  child: Text(l10n.skipInstructions),
                ),
              ],
            ),
          ),
        ),
        _Step.running => KeepScreenOn(
          child: switch (widget.exercise) {
            final BreathingProtocol p => BreathingGuide(
              protocol: p,
              vibrate: preferences.vibrate,
              say: preferences.voice ? _say : null,
              onFinished: _finished,
            ),
            final RelaxationProtocol p => RelaxationGuide(
              protocol: p,
              vibrate: preferences.vibrate,
              say: preferences.voice ? _say : null,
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
