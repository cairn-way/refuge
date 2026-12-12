import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/problems/problem_options.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class _OptionFields {
  _OptionFields([ProblemOption o = const ProblemOption()])
    : text = TextEditingController(text: o.text),
      pros = TextEditingController(text: o.pros),
      cons = TextEditingController(text: o.cons);

  final TextEditingController text;
  final TextEditingController pros;
  final TextEditingController cons;

  ProblemOption get value => ProblemOption(
    text: text.text.trim(),
    pros: pros.text.trim(),
    cons: cons.text.trim(),
  );

  void dispose() {
    text.dispose();
    pros.dispose();
    cons.dispose();
  }
}

class ProblemEditPage extends ConsumerStatefulWidget {
  const ProblemEditPage({super.key, this.record});

  final ProblemRecord? record;

  @override
  ConsumerState<ProblemEditPage> createState() => _ProblemEditPageState();
}

class _ProblemEditPageState extends ConsumerState<ProblemEditPage> {
  late final _problem = TextEditingController(text: widget.record?.problem);
  late final _goal = TextEditingController(text: widget.record?.goal);
  late final _plan = TextEditingController(text: widget.record?.plan);
  late final _outcome = TextEditingController(text: widget.record?.outcome);
  late final _options = [
    for (final o in widget.record?.options ?? const <ProblemOption>[])
      _OptionFields(o),
    if ((widget.record?.options ?? const []).isEmpty) _OptionFields(),
  ];
  late int? _chosen = widget.record?.chosen;
  late int? _solved = widget.record?.solved;

  @override
  void dispose() {
    for (final c in [_problem, _goal, _plan, _outcome]) {
      c.dispose();
    }
    for (final o in _options) {
      o.dispose();
    }
    super.dispose();
  }

  ({List<ProblemOption> options, int? chosen}) get _compact =>
      compactOptions([for (final o in _options) o.value], _chosen);

  Future<void> _save() {
    final compact = _compact;
    return ref
        .read(problemRecordsProvider.notifier)
        .save(
          ProblemRecord(
            id: widget.record?.id ?? newId(),
            at: widget.record?.at ?? DateTime.now(),
            problem: _problem.text.trim(),
            goal: _goal.text.trim(),
            options: compact.options,
            chosen: compact.chosen,
            plan: _plan.text.trim(),
            outcome: _outcome.text.trim(),
            solved: _solved,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final record = widget.record;
    return ListenableBuilder(
      listenable: Listenable.merge([
        _problem,
        for (final o in _options) o.text,
      ]),
      builder: (context, _) {
        final named = [
          for (var i = 0; i < _options.length; i++)
            if (_options[i].text.text.trim().isNotEmpty) i,
        ];
        return EditorScaffold(
          title: l10n.problemSolving,
          canSave: _problem.text.trim().isNotEmpty,
          values: () {
            final compact = _compact;
            return [
              for (final c in [_problem, _goal, _plan, _outcome]) c.text.trim(),
              for (final o in compact.options) ...[o.text, o.pros, o.cons],
              compact.chosen,
              _solved,
            ];
          },
          onSave: _save,
          onDelete: record == null
              ? null
              : () =>
                    ref.read(problemRecordsProvider.notifier).remove(record.id),
          deleteQuestion: l10n.deleteProblemQuestion,
          children: [
            Text(
              l10n.problemIntro,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            FormStep(l10n.problemStepDefine, number: 1),
            NoteField(
              controller: _problem,
              label: l10n.problemField,
              hint: l10n.problemFieldHint,
            ),
            NoteField(
              controller: _goal,
              label: l10n.goalField,
              hint: l10n.goalFieldHint,
            ),
            FormStep(
              l10n.problemStepOptions,
              number: 2,
              hint: l10n.problemStepOptionsHint,
            ),
            for (var i = 0; i < _options.length; i++)
              NoteField(
                controller: _options[i].text,
                label: l10n.optionN(i + 1),
                maxLines: 2,
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => setState(() => _options.add(_OptionFields())),
                icon: const Icon(Icons.add),
                label: Text(l10n.addOption),
              ),
            ),
            if (named.isNotEmpty) ...[
              FormStep(
                l10n.problemStepWeigh,
                number: 3,
                hint: l10n.problemStepWeighHint,
              ),
              RadioGroup<int>(
                groupValue: _chosen,
                onChanged: (v) => setState(() => _chosen = v),
                child: Column(
                  children: [for (final i in named) _optionCard(l10n, i)],
                ),
              ),
            ],
            if (_chosen != null) ...[
              FormStep(l10n.problemStepPlan, number: 4),
              NoteField(
                controller: _plan,
                label: l10n.planField,
                hint: l10n.planFieldHint,
              ),
              FormStep(
                l10n.problemStepReview,
                number: 5,
                hint: l10n.problemStepReviewHint,
              ),
              NoteField(controller: _outcome, label: l10n.outcomeField),
              ScaleSlider(
                label: l10n.solvedField,
                value: _solved,
                onChanged: (v) => setState(() => _solved = v),
                lowLabel: l10n.solvedLow,
                highLabel: l10n.solvedHigh,
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _optionCard(AppLocalizations l10n, int i) => Card.outlined(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RadioListTile<int>(
            value: i,
            contentPadding: EdgeInsets.zero,
            title: Text(_options[i].text.text.trim()),
            subtitle: _chosen == i ? Text(l10n.chosenOption) : null,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              children: [
                NoteField(
                  controller: _options[i].pros,
                  label: l10n.pros,
                  maxLines: 3,
                ),
                NoteField(
                  controller: _options[i].cons,
                  label: l10n.cons,
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
