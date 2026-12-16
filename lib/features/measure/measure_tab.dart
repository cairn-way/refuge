import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/measure/questionnaire_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class MeasureTab extends ConsumerWidget {
  const MeasureTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return PageBody(
      children: [
        IntroCard(
          text: l10n.measureIntro,
          collapsed:
              ref.watch(questionnaireResultsProvider).value?.isNotEmpty ??
              false,
        ),
        const SizedBox(height: 8),
        AsyncBody(
          value: ref.watch(questionnaireResultsProvider),
          builder: (results) => Column(
            children: [
              for (final q in questionnaires)
                _QuestionnaireCard(
                  questionnaire: q,
                  results: [
                    for (final r in results)
                      if (r.questionnaire == q.id) r,
                  ]..sort((a, b) => a.at.compareTo(b.at)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuestionnaireCard extends ConsumerWidget {
  const _QuestionnaireCard({
    required this.questionnaire,
    required this.results,
  });

  final Questionnaire questionnaire;
  final List<QuestionnaireResult> results;

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    QuestionnaireResult result,
  ) async {
    if (!await confirm(
      context,
      AppLocalizations.of(context).deleteResultQuestion,
    )) {
      return;
    }
    await ref.read(questionnaireResultsProvider.notifier).remove(result.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final q = questionnaire;
    final last = results.lastOrNull;
    final scores = [for (final r in results) q.scoreOf(r.answers)];
    final recall = q.recallDays;
    final nextDate = recall == null
        ? null
        : last?.at.add(Duration(days: recall));
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.name, style: theme.textTheme.titleLarge),
            Text(q.purpose.of(context)),
            if (last != null) ...[
              const SizedBox(height: 12),
              Text(
                l10n.lastScore(
                  scoreSummary(context, q, last),
                  formatDate(context, last.at),
                ),
                style: theme.textTheme.bodyLarge,
              ),
            ],
            if (recall != null && results.length >= 2) ...[
              const SizedBox(height: 12),
              Sparkline(
                values: scores,
                max: q.maxScore,
                semanticLabel: l10n.latestScores(
                  scores
                      .skip(scores.length > 8 ? scores.length - 8 : 0)
                      .join(', '),
                ),
              ),
            ],
            if (nextDate != null && nextDate.isAfter(DateTime.now())) ...[
              const SizedBox(height: 8),
              Text(
                l10n.retakeFrom(formatDate(context, nextDate)),
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (q.note case final note?) ...[
              const SizedBox(height: 8),
              Text(note.of(context), style: theme.textTheme.bodySmall),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () => pushPage<void>(
                  context,
                  QuestionnairePage(questionnaire: q),
                ),
                child: Text(l10n.fillIn),
              ),
            ),
            if (results.isNotEmpty)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Text(l10n.historyCount(results.length)),
                children: [
                  for (final r in results.reversed)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(scoreSummary(context, q, r)),
                      subtitle: Text(formatDate(context, r.at)),
                      trailing: IconButton(
                        tooltip: l10n.delete,
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _delete(context, ref, r),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

String scoreSummary(
  BuildContext context,
  Questionnaire q,
  QuestionnaireResult result,
) {
  final score = q.scoreOf(result.answers);
  final band = q.band(score);
  return band == null
      ? q.scoreText(score)
      : '${q.scoreText(score)}, ${band.label.of(context)}';
}
