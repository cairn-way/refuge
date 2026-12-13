import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/exposure/exposure_data.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class _StepFields {
  _StepFields([ExposureStep? step])
    : id = step?.id ?? newId(),
      text = TextEditingController(text: step?.text),
      fear = step?.fear;

  final String id;
  final TextEditingController text;
  int? fear;

  ExposureStep get value =>
      ExposureStep(id: id, text: text.text.trim(), fear: fear);
}

class LadderEditPage extends ConsumerStatefulWidget {
  const LadderEditPage({super.key, this.ladder});

  final ExposureLadder? ladder;

  @override
  ConsumerState<LadderEditPage> createState() => _LadderEditPageState();
}

class _LadderEditPageState extends ConsumerState<LadderEditPage> {
  late final _fear = TextEditingController(text: widget.ladder?.fear);
  late final _goal = TextEditingController(text: widget.ladder?.goal);
  late final _steps = [
    for (final s in widget.ladder?.steps ?? const <ExposureStep>[])
      _StepFields(s),
    if ((widget.ladder?.steps ?? const []).isEmpty) _StepFields(),
  ];

  @override
  void dispose() {
    _fear.dispose();
    _goal.dispose();
    for (final s in _steps) {
      s.text.dispose();
    }
    super.dispose();
  }

  Future<void> _save() => saveLadder(
    ref,
    ExposureLadder(
      id: widget.ladder?.id ?? newId(),
      at: widget.ladder?.at ?? DateTime.now(),
      fear: _fear.text.trim(),
      goal: _goal.text.trim(),
      steps: stepsByFear([
        for (final s in _steps)
          if (s.text.text.trim().isNotEmpty) s.value,
      ]),
    ),
  );

  void _removeStep(_StepFields step) {
    setState(() => _steps.remove(step));
    WidgetsBinding.instance.addPostFrameCallback((_) => step.text.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ladder = widget.ladder;
    return ListenableBuilder(
      listenable: _fear,
      builder: (context, _) => EditorScaffold(
        title: l10n.exposureLadder,
        canSave: _fear.text.trim().isNotEmpty,
        values: () => [
          _fear.text.trim(),
          _goal.text.trim(),
          for (final s in _steps)
            if (s.text.text.trim().isNotEmpty) ...[s.id, s.value.text, s.fear],
        ],
        onSave: _save,
        onDelete: ladder == null ? null : () => deleteLadder(ref, ladder),
        deleteQuestion: l10n.deleteLadderQuestion,
        children: [
          Text(
            l10n.exposureIntro,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          NoteField(
            controller: _fear,
            label: l10n.ladderFear,
            hint: l10n.ladderFearHint,
            maxLines: 2,
          ),
          NoteField(
            controller: _goal,
            label: l10n.ladderGoal,
            hint: l10n.ladderGoalHint,
            maxLines: 2,
          ),
          FormStep(l10n.ladderSteps, hint: l10n.ladderStepsHint),
          for (final (i, step) in _steps.indexed)
            Card.outlined(
              key: ObjectKey(step),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: NoteField(
                            controller: step.text,
                            label: l10n.stepN(i + 1),
                            maxLines: 2,
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.removeStep,
                          icon: const Icon(Icons.close),
                          onPressed: () => _removeStep(step),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ScaleSlider(
                        label: l10n.expectedFear,
                        value: step.fear,
                        onChanged: (v) => setState(() => step.fear = v),
                        lowLabel: l10n.fearNone,
                        highLabel: l10n.fearWorst,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => setState(() => _steps.add(_StepFields())),
              icon: const Icon(Icons.add),
              label: Text(l10n.addStep),
            ),
          ),
          const SizedBox(height: 16),
          IntroCard(text: l10n.exposureWarning),
        ],
      ),
    );
  }
}
