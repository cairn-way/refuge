import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/sleep/sleep_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class SleepSection extends ConsumerWidget {
  const SleepSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(l10n.sleep),
        AsyncBody(
          value: ref.watch(sleepEntriesProvider),
          builder: (entries) {
            final today = entries
                .where((e) => e.id == dayKey(DateTime.now()))
                .firstOrNull;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (today != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.bedtime_outlined),
                    title: Text(l10n.lastNight),
                    subtitle: Text(nightLine(context, today)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => openSleepEntry(context, entries, today),
                  ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (today == null)
                      FilledButton.tonalIcon(
                        onPressed: () => openSleepEntry(context, entries),
                        icon: const Icon(Icons.bedtime_outlined),
                        label: Text(l10n.logNight),
                      ),
                    OutlinedButton(
                      onPressed: () =>
                          pushPage<void>(context, const SleepPage()),
                      child: Text(l10n.sleepDiary),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
