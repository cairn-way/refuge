import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/sleep/sleep_entry_edit_page.dart';
import 'package:refuge/features/sleep/sleep_stats.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

Future<void> openSleepEntry(
  BuildContext context,
  List<SleepEntry> entries, [
  SleepEntry? entry,
]) {
  final latest = entries.isEmpty
      ? null
      : entries.reduce((a, b) => a.night.isAfter(b.night) ? a : b);
  return pushPage<void>(
    context,
    SleepEntryEditPage(entry: entry, previous: latest),
  );
}

String nightLine(BuildContext context, SleepEntry e) {
  final l10n = AppLocalizations.of(context);
  return l10n.nightLine(
    formatMinutesOfDay(context, e.bedTime),
    formatMinutesOfDay(context, e.wakeTime),
    formatDuration(e.minutesAsleep),
    e.quality,
  );
}

final sleepDiaryProvider =
    FutureProvider.autoDispose<(List<SleepEntry>, List<CrisisEntry>)>(
      (ref) async => (
        await ref.watch(sleepEntriesProvider.future),
        await ref.watch(crisisEntriesProvider.future),
      ),
    );

class SleepPage extends ConsumerWidget {
  const SleepPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final decimal = NumberFormat(
      '0.0',
      Localizations.localeOf(context).toString(),
    );
    final entries = ref.watch(sleepEntriesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.sleepDiary)),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: entries.hasValue
            ? () => openSleepEntry(context, entries.requireValue)
            : null,
        icon: const Icon(Icons.add),
        label: Text(l10n.logNight),
      ),
      body: AsyncBody(
        value: ref.watch(sleepDiaryProvider),
        builder: (diary) {
          final (entries, crises) = diary;
          final summary = summarizeRecent(entries, DateTime.now());
          final link = crisisSleepLink(entries, crises);
          final sorted = [...entries]
            ..sort((a, b) => b.night.compareTo(a.night));
          return PageBody(
            bottomPadding: fabClearance,
            children: [
              IntroCard(text: l10n.sleepIntro, collapsed: entries.isNotEmpty),
              if (summary != null) ...[
                SectionTitle(l10n.lastTwoWeeks(summary.nights)),
                Text(
                  l10n.sleepAverages(
                    formatDuration(summary.inBed),
                    formatDuration(summary.asleep),
                    decimal.format(summary.quality),
                  ),
                ),
                if (summary.slowNights > 0) ...[
                  const SizedBox(height: 4),
                  Text(l10n.slowNights(summary.slowNights)),
                ],
              ],
              if (link != null) ...[
                SectionTitle(l10n.sleepAndCrises),
                Text(
                  l10n.sleepBeforeCrisis(
                    decimal.format(link.before),
                    link.beforeCount,
                    decimal.format(link.other),
                    link.otherCount,
                  ),
                ),
                const SizedBox(height: 4),
                Text(l10n.patternsNote, style: theme.textTheme.bodySmall),
              ],
              SectionTitle(l10n.sleepTips),
              for (final tip in [
                l10n.sleepTipGetUp,
                l10n.sleepTipBedForSleep,
                l10n.sleepTipSameTime,
                l10n.sleepTipNaps,
                l10n.sleepTipRestriction,
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 6, right: 8),
                        child: Icon(Icons.circle, size: 6),
                      ),
                      Expanded(child: Text(tip)),
                    ],
                  ),
                ),
              SectionTitle(l10n.history),
              if (sorted.isEmpty) Text(l10n.noNightYet),
              for (final e in sorted)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(formatDate(context, e.night)),
                  subtitle: Text(nightLine(context, e)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => openSleepEntry(context, entries, e),
                ),
            ],
          );
        },
      ),
    );
  }
}
