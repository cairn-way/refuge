import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/crisis.dart';
import 'package:refuge/core/stats.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/compassion/after_crisis_card.dart';
import 'package:refuge/features/crisis/crisis_calendar.dart';
import 'package:refuge/features/crisis/crisis_entry_edit_page.dart';
import 'package:refuge/features/crisis/crisis_plan_edit_page.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/features/crisis/imagined_place_edit_page.dart';
import 'package:refuge/features/crisis/imagined_place_view.dart';
import 'package:refuge/features/crisis/today_check.dart';
import 'package:refuge/features/self_messages/self_messages_page.dart';
import 'package:refuge/features/sleep/sleep_section.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

/// Fewer crises than this say nothing about patterns.
const minEntriesForPatterns = 3;

class CrisisTab extends ConsumerWidget {
  const CrisisTab({super.key});

  void _open(BuildContext context, [CrisisEntry? entry]) =>
      pushPage<void>(context, CrisisEntryEditPage(entry: entry));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final plan = ref.watch(crisisPlanProvider).value;
    final place = ref.watch(imaginedPlaceProvider).value;
    final messages = ref.watch(selfMessagesProvider).value ?? const [];
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => _open(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.logCrisis),
      ),
      body: PageBody(
        bottomPadding: fabClearance,
        children: [
          if (plan != null)
            ActionCard(
              title: l10n.crisisPlan,
              body: plan.isEmpty && messages.isEmpty && (place?.isEmpty ?? true)
                  ? l10n.crisisPlanEmpty
                  : l10n.crisisPlanReady,
              actions: [
                if (!plan.isEmpty ||
                    messages.isNotEmpty ||
                    !(place?.isEmpty ?? true))
                  FilledButton.icon(
                    onPressed: () => openCrisisPlan(context, plan),
                    icon: const Icon(Icons.shield_outlined),
                    label: Text(l10n.openPlan),
                  ),
                OutlinedButton(
                  onPressed: () =>
                      pushPage<void>(context, CrisisPlanEditPage(plan: plan)),
                  child: Text(plan.isEmpty ? l10n.writePlan : l10n.editPlan),
                ),
                OutlinedButton(
                  onPressed: () =>
                      pushPage<void>(context, const SelfMessagesPage()),
                  child: Text(l10n.selfMessages),
                ),
              ],
            ),
          if (place != null) ...[
            const SizedBox(height: 8),
            ActionCard(
              title: l10n.imaginedPlace,
              body: place.isEmpty
                  ? l10n.imaginedPlaceEmpty
                  : l10n.imaginedPlaceReady,
              actions: [
                if (!place.isEmpty)
                  FilledButton.icon(
                    onPressed: () => openImaginedPlace(context, place),
                    icon: const Icon(Icons.landscape_outlined),
                    label: Text(l10n.goThere),
                  ),
                OutlinedButton(
                  onPressed: () => pushPage<void>(
                    context,
                    ImaginedPlaceEditPage(place: place),
                  ),
                  child: Text(
                    place.isEmpty ? l10n.describePlace : l10n.editPlace,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          const TodayCheck(),
          const AfterCrisisCard(),
          SectionTitle(l10n.calendar),
          Text(l10n.calendarHint, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          const CrisisCalendar(),
          const SleepSection(),
          const SizedBox(height: 16),
          IntroCard(
            text: l10n.crisisIntro,
            collapsed:
                ref.watch(crisisEntriesProvider).value?.isNotEmpty ?? false,
          ),
          AsyncBody(
            value: ref.watch(crisisEntriesProvider),
            builder: (entries) => _CrisisHistory(
              entries: entries,
              onOpen: (e) => _open(context, e),
            ),
          ),
        ],
      ),
    );
  }
}

class _CrisisHistory extends StatelessWidget {
  const _CrisisHistory({required this.entries, required this.onOpen});

  final List<CrisisEntry> entries;
  final ValueChanged<CrisisEntry> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sorted = [...entries]..sort((a, b) => b.at.compareTo(a.at));
    final top = topCounts([for (final e in entries) ...e.triggers], 3);
    final decimal = NumberFormat(
      '0.0',
      Localizations.localeOf(context).toString(),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (entries.length >= minEntriesForPatterns) ...[
          SectionTitle(l10n.patterns),
          for (final t in top)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.bolt_outlined),
              title: Text(crisisTriggers[t.key]?.of(context) ?? t.key),
              trailing: Text(
                l10n.crisisCount(t.value),
                style: theme.textTheme.bodyMedium,
              ),
            ),
          if ((
                mean(entries.map((e) => e.sensoryLoad).nonNulls),
                mean(entries.map((e) => e.fatigue).nonNulls),
              )
              case (final load?, final fatigue?)) ...[
            const SizedBox(height: 4),
            Text(
              l10n.averageLoad(decimal.format(load), decimal.format(fatigue)),
            ),
          ],
          const SizedBox(height: 4),
          Text(l10n.patternsNote, style: theme.textTheme.bodySmall),
        ],
        SectionTitle(l10n.history),
        if (entries.isEmpty) Text(l10n.noCrisisYet),
        for (final e in sorted)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(crisisKinds[e.kind]!.of(context)),
            subtitle: Text(
              [
                formatDateTime(context, e.at),
                for (final t in e.triggers) crisisTriggers[t]?.of(context) ?? t,
              ].join(', '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onOpen(e),
          ),
      ],
    );
  }
}
