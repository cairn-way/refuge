import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/features/info/help_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class QuestionnaireResultPage extends StatelessWidget {
  const QuestionnaireResultPage({
    super.key,
    required this.questionnaire,
    required this.result,
  });

  final Questionnaire questionnaire;
  final QuestionnaireResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final q = questionnaire;
    final score = q.scoreOf(result.answers);
    final band = q.band(score);
    final flagged = q.flagsSafety(result.answers);
    return Scaffold(
      appBar: AppBar(title: Text(q.name)),
      body: PageBody(
        children: [
          if (flagged) ...[
            CrisisCard(message: l10n.safetyMessage),
            const SizedBox(height: 16),
          ],
          Text(
            q.scoreText(score),
            style: theme.textTheme.displayMedium?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          if (band != null)
            Text(
              l10n.severity(band.label.of(context)),
              style: theme.textTheme.titleLarge,
            ),
          const SizedBox(height: 16),
          Text(
            q.aboveThreshold(score)
                ? l10n.aboveThreshold(q.referralThreshold)
                : l10n.belowThreshold(q.referralThreshold),
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          Text(l10n.screeningNotDiagnosis, style: theme.textTheme.bodyMedium),
          if (q.note case final note?) ...[
            const SizedBox(height: 12),
            Text(note.of(context), style: theme.textTheme.bodySmall),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.done),
          ),
        ],
      ),
    );
  }
}
