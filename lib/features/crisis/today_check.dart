import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/crisis/crisis_calendar.dart';
import 'package:refuge/features/crisis/day_sheet.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

/// Asks about today until the day has a mark or a crisis.
class TodayCheck extends ConsumerWidget {
  const TodayCheck({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final today = DateTime.now();
    final statuses = ref.watch(dayStatusesProvider).value;
    if (statuses == null) return const SizedBox.shrink();
    if (statuses[dayKey(today)]?.isEmpty == false) {
      return const SizedBox.shrink();
    }
    return ActionCard(
      outlined: true,
      title: l10n.todayQuestion,
      actions: [
        FilledButton.tonal(
          onPressed: () => markDay(ref, today, DayMood.good),
          child: Text(l10n.markGood),
        ),
        FilledButton.tonal(
          onPressed: () => markDay(ref, today, DayMood.hard),
          child: Text(l10n.markHard),
        ),
        OutlinedButton(
          onPressed: () => openCrisisEntry(context, today),
          child: Text(l10n.markCrisis),
        ),
      ],
    );
  }
}
