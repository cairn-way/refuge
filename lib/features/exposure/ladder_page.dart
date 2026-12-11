import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/exposure/exposure_data.dart';
import 'package:refuge/features/exposure/ladder_edit_page.dart';
import 'package:refuge/features/exposure/step_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class LadderPage extends ConsumerWidget {
  const LadderPage({super.key, required this.ladderId});

  final String ladderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ladder = ref
        .watch(exposureLaddersProvider)
        .value
        ?.where((l) => l.id == ladderId)
        .firstOrNull;
    final attempts = ref.watch(exposureAttemptsProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.exposureLadder),
        actions: [
          if (ladder != null)
            IconButton(
              tooltip: l10n.edit,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () =>
                  pushPage<void>(context, LadderEditPage(ladder: ladder)),
            ),
        ],
      ),
      body: ladder == null
          ? const SizedBox.shrink()
          : PageBody(
              children: [
                Text(
                  ladder.fear,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                if (ladder.goal.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(l10n.ladderGoalShown(ladder.goal)),
                ],
                const SizedBox(height: 16),
                IntroCard(text: l10n.exposureHowTo),
                SectionTitle(l10n.ladderSteps),
                if (ladder.steps.isEmpty) Text(l10n.noStepYet),
                for (final step in stepsByFear(ladder.steps))
                  _StepTile(
                    ladder: ladder,
                    step: step,
                    attempts: attemptsFor(
                      attempts,
                      ladder: ladder.id,
                      step: step.id,
                    ),
                  ),
              ],
            ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.ladder,
    required this.step,
    required this.attempts,
  });

  final ExposureLadder ladder;
  final ExposureStep step;
  final List<ExposureAttempt> attempts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final lastPeak = attempts.firstOrNull?.fearPeak;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.secondaryContainer,
        child: Text(step.fear?.toString() ?? '?'),
      ),
      title: Text(step.text),
      subtitle: Text(
        [
          l10n.attemptCount(attempts.length),
          if (lastPeak != null) l10n.lastPeakFear(lastPeak),
        ].join(', '),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => pushPage<void>(
        context,
        StepPage(ladderId: ladder.id, stepId: step.id),
      ),
    );
  }
}
