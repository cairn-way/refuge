import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/measure/questionnaire_result_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class QuestionnairePage extends ConsumerStatefulWidget {
  const QuestionnairePage({super.key, required this.questionnaire});

  final Questionnaire questionnaire;

  @override
  ConsumerState<QuestionnairePage> createState() => _QuestionnairePageState();
}

class _QuestionnairePageState extends ConsumerState<QuestionnairePage> {
  late final List<int?> _answers = List.filled(
    widget.questionnaire.items.length,
    null,
  );

  Future<void> _submit() async {
    final result = QuestionnaireResult(
      id: newId(),
      at: DateTime.now(),
      questionnaire: widget.questionnaire.id,
      answers: _answers.cast<int>(),
    );
    await ref.read(questionnaireResultsProvider.notifier).save(result);
    if (!mounted) return;
    await replacePage<void>(
      context,
      QuestionnaireResultPage(
        questionnaire: widget.questionnaire,
        result: result,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final q = widget.questionnaire;
    return Scaffold(
      appBar: AppBar(title: Text(q.name)),
      body: PageBody(
        children: [
          Text(q.stem.of(context), style: theme.textTheme.titleMedium),
          for (final (i, item) in q.items.indexed)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${i + 1}. ${item.of(context)}'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      for (final (j, option) in q.options.indexed)
                        ChoiceChip(
                          label: Text(option.of(context)),
                          selected: _answers[i] == j,
                          onSelected: (_) => setState(() => _answers[i] = j),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _answers.contains(null) ? null : _submit,
            child: Text(l10n.seeResult),
          ),
        ],
      ),
    );
  }
}
