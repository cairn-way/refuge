import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/exposure/attempt_edit_page.dart';
import 'package:refuge/features/exposure/exposure_data.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class StepPage extends ConsumerWidget {
  const StepPage({super.key, required this.ladderId, required this.stepId});

  final String ladderId;
  final String stepId;

  void _open(BuildContext context, [ExposureAttempt? attempt]) =>
      pushPage<void>(
        context,
        AttemptEditPage(ladderId: ladderId, stepId: stepId, attempt: attempt),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final step = ref
        .watch(exposureLaddersProvider)
        .value
        ?.where((l) => l.id == ladderId)
        .firstOrNull
        ?.steps
        .where((s) => s.id == stepId)
        .firstOrNull;
    final attempts = attemptsFor(
      ref.watch(exposureAttemptsProvider).value ?? const [],
      ladder: ladderId,
      step: stepId,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.exposureStep)),
      floatingActionButton: step == null
          ? null
          : FloatingActionButton.extended(
              heroTag: null,
              onPressed: () => _open(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.newAttempt),
            ),
      body: step == null
          ? const SizedBox.shrink()
          : PageBody(
              bottomPadding: fabClearance,
              children: [
                Text(step.text, style: Theme.of(context).textTheme.titleLarge),
                if (step.fear case final fear?) ...[
                  const SizedBox(height: 8),
                  Text(l10n.expectedFearShown(fear)),
                ],
                SectionTitle(l10n.attempts),
                if (attempts.isEmpty) Text(l10n.noAttemptYet),
                for (final a in attempts)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(formatDateTime(context, a.at)),
                    subtitle: Text(
                      [
                        if (a.fearBefore case final f?) l10n.fearBeforeShort(f),
                        if (a.fearPeak case final f?) l10n.fearPeakShort(f),
                        if (a.fearAfter case final f?) l10n.fearAfterShort(f),
                        if (a.outcome.isNotEmpty) a.outcome,
                      ].join(', '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _open(context, a),
                  ),
              ],
            ),
    );
  }
}
