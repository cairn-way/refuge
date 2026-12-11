import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/crisis.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/crisis/crisis_entry_edit_page.dart';
import 'package:refuge/features/crisis/day_status.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

Future<void> markDay(WidgetRef ref, DateTime day, DayMood mood) => ref
    .read(dayChecksProvider.notifier)
    .save(DayCheck(day: DateUtils.dateOnly(day), mood: mood));

Future<void> openCrisisEntry(
  BuildContext context,
  DateTime day, [
  CrisisEntry? entry,
]) => pushPage<void>(context, CrisisEntryEditPage(entry: entry, day: day));

Future<void> showDaySheet(
  BuildContext context,
  WidgetRef ref,
  DayStatus status,
) {
  final l10n = AppLocalizations.of(context);
  final day = status.day;
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) {
      void then(void Function() action) {
        Navigator.pop(sheet);
        action();
      }

      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                formatLongDate(context, day),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final e in status.crises)
              ListTile(
                leading: Icon(
                  Icons.bolt,
                  color: Theme.of(context).colorScheme.error,
                ),
                title: Text(crisisKinds[e.kind]!.of(context)),
                subtitle: Text(formatDateTime(context, e.at)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => then(() => openCrisisEntry(context, day, e)),
              ),
            if (status.crises.isEmpty)
              for (final (mood, color, label) in [
                (DayMood.good, AppColors.goodDay, l10n.legendGood),
                (DayMood.hard, AppColors.hardDay, l10n.legendHard),
              ])
                ListTile(
                  leading: Icon(Icons.circle, color: color),
                  title: Text(label),
                  selected: status.check?.mood == mood,
                  onTap: () => then(() => markDay(ref, day, mood)),
                ),
            ListTile(
              leading: const Icon(Icons.add),
              title: Text(l10n.logCrisis),
              onTap: () => then(() => openCrisisEntry(context, day)),
            ),
            if (status.check case final check?)
              ListTile(
                leading: const Icon(Icons.backspace_outlined),
                title: Text(l10n.clearDay),
                onTap: () => then(
                  () => ref.read(dayChecksProvider.notifier).remove(check.id),
                ),
              ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}
