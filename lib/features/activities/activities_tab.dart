import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/activities/activity_stats.dart';
import 'package:refuge/features/activities/complete_activity_sheet.dart';
import 'package:refuge/features/activities/plan_activity_dialog.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class ActivitiesTab extends ConsumerWidget {
  const ActivitiesTab({super.key});

  Future<void> _plan(
    BuildContext context,
    WidgetRef ref, [
    Activity? activity,
  ]) async {
    final planned = await showDialog<Activity>(
      context: context,
      builder: (_) => PlanActivityDialog(activity: activity),
    );
    if (planned != null) {
      await ref.read(activitiesProvider.notifier).save(planned);
    }
  }

  Future<void> _complete(
    BuildContext context,
    WidgetRef ref,
    Activity activity,
  ) async {
    final done = await showModalBottomSheet<Activity>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => CompleteActivitySheet(activity),
    );
    if (done != null) await ref.read(activitiesProvider.notifier).save(done);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => _plan(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.planActivity),
      ),
      body: PageBody(
        bottomPadding: fabClearance,
        children: [
          IntroCard(
            text: l10n.activitiesIntro,
            collapsed: ref.watch(activitiesProvider).value?.isNotEmpty ?? false,
          ),
          AsyncBody(
            value: ref.watch(activitiesProvider),
            builder: (activities) => _ActivityLists(
              activities: activities,
              onEdit: (a) => _plan(context, ref, a),
              onComplete: (a) => _complete(context, ref, a),
              onDelete: (a) =>
                  ref.read(activitiesProvider.notifier).remove(a.id),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityLists extends StatelessWidget {
  const _ActivityLists({
    required this.activities,
    required this.onEdit,
    required this.onComplete,
    required this.onDelete,
  });

  final List<Activity> activities;
  final ValueChanged<Activity> onEdit;
  final ValueChanged<Activity> onComplete;
  final ValueChanged<Activity> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final planned = [
      for (final a in activities)
        if (!a.done) a,
    ]..sort((a, b) => a.plannedFor.compareTo(b.plannedFor));
    final done = [
      for (final a in activities)
        if (a.done) a,
    ]..sort((a, b) => b.doneAt!.compareTo(a.doneAt!));
    final best = bestActivities(done);
    final today = DateUtils.dateOnly(DateTime.now());

    Widget dismissible(Activity a, Widget child) => Dismissible(
      key: ValueKey(a.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        color: theme.colorScheme.errorContainer,
        child: Icon(
          Icons.delete_outline,
          color: theme.colorScheme.onErrorContainer,
        ),
      ),
      confirmDismiss: (_) =>
          confirm(context, l10n.deleteActivityQuestion(a.title)),
      onDismissed: (_) => onDelete(a),
      child: child,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (best.isNotEmpty) ...[
          SectionTitle(l10n.whatHelped, info: l10n.whatHelpedHint),
          for (final a in best)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.star_outline),
              title: Text(a.title),
              subtitle: Text(l10n.pleasureMastery(a.pleasure!, a.mastery!)),
            ),
        ],
        SectionTitle(l10n.planned),
        if (planned.isEmpty) Text(l10n.nothingPlanned),
        for (final a in planned)
          dismissible(
            a,
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event_outlined),
              title: Text(a.title),
              subtitle: Text(
                a.plannedFor.isBefore(today)
                    ? l10n.plannedLate(formatDate(context, a.plannedFor))
                    : formatDate(context, a.plannedFor),
              ),
              trailing: IconButton(
                tooltip: l10n.markDone,
                icon: const Icon(Icons.check_circle_outline),
                onPressed: () => onComplete(a),
              ),
              onTap: () => onEdit(a),
            ),
          ),
        if (done.isNotEmpty) ...[
          SectionTitle(l10n.doneActivities),
          ShortList(
            children: [
              for (final a in done)
                dismissible(
                  a,
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.check_circle,
                      color: theme.colorScheme.primary,
                    ),
                    title: Text(a.title),
                    subtitle: Text(
                      [
                        formatDate(context, a.doneAt!),
                        if (a.pleasure != null && a.mastery != null)
                          l10n.pleasureMastery(a.pleasure!, a.mastery!),
                      ].join(', '),
                    ),
                    onTap: () => onComplete(a),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
