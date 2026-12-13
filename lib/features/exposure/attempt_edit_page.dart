import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class AttemptEditPage extends ConsumerStatefulWidget {
  const AttemptEditPage({
    super.key,
    required this.ladderId,
    required this.stepId,
    this.attempt,
  });

  final String ladderId;
  final String stepId;
  final ExposureAttempt? attempt;

  @override
  ConsumerState<AttemptEditPage> createState() => _AttemptEditPageState();
}

class _AttemptEditPageState extends ConsumerState<AttemptEditPage> {
  late final _expectation = TextEditingController(
    text: widget.attempt?.expectation,
  );
  late final _outcome = TextEditingController(text: widget.attempt?.outcome);
  late int? _before = widget.attempt?.fearBefore;
  late int? _peak = widget.attempt?.fearPeak;
  late int? _after = widget.attempt?.fearAfter;

  @override
  void dispose() {
    _expectation.dispose();
    _outcome.dispose();
    super.dispose();
  }

  Future<void> _save() => ref
      .read(exposureAttemptsProvider.notifier)
      .save(
        ExposureAttempt(
          id: widget.attempt?.id ?? newId(),
          ladder: widget.ladderId,
          step: widget.stepId,
          at: widget.attempt?.at ?? DateTime.now(),
          expectation: _expectation.text.trim(),
          fearBefore: _before,
          fearPeak: _peak,
          fearAfter: _after,
          outcome: _outcome.text.trim(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final attempt = widget.attempt;
    Widget fear(String label, int? value, ValueChanged<int> onChanged) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: ScaleSlider(
            label: label,
            value: value,
            onChanged: onChanged,
            lowLabel: l10n.fearNone,
            highLabel: l10n.fearWorst,
          ),
        );
    return EditorScaffold(
      title: l10n.attempt,
      values: () => [
        _expectation.text.trim(),
        _outcome.text.trim(),
        _before,
        _peak,
        _after,
      ],
      onSave: _save,
      onDelete: attempt == null
          ? null
          : () =>
                ref.read(exposureAttemptsProvider.notifier).remove(attempt.id),
      deleteQuestion: l10n.deleteAttemptQuestion,
      children: [
        FormStep(l10n.attemptBefore, number: 1),
        NoteField(
          controller: _expectation,
          label: l10n.attemptExpectation,
          hint: l10n.attemptExpectationHint,
        ),
        fear(l10n.fearBefore, _before, (v) => setState(() => _before = v)),
        FormStep(l10n.attemptAfter, number: 2),
        fear(l10n.fearPeak, _peak, (v) => setState(() => _peak = v)),
        fear(l10n.fearAfter, _after, (v) => setState(() => _after = v)),
        NoteField(
          controller: _outcome,
          label: l10n.attemptOutcome,
          hint: l10n.attemptOutcomeHint,
        ),
      ],
    );
  }
}
