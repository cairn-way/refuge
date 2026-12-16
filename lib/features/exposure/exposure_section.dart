import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/providers.dart';
import 'package:refuge/features/exposure/ladder_edit_page.dart';
import 'package:refuge/features/exposure/ladder_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class ExposureSection extends ConsumerWidget {
  const ExposureSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ActionCard(
          outlined: true,
          title: l10n.exposure,
          body: l10n.exposureCardHint,
          actions: [
            OutlinedButton.icon(
              onPressed: () => pushPage<void>(context, const LadderEditPage()),
              icon: const Icon(Icons.stairs_outlined),
              label: Text(l10n.newLadder),
            ),
          ],
        ),
        AsyncBody(
          value: ref.watch(exposureLaddersProvider),
          builder: (ladders) {
            if (ladders.isEmpty) return const SizedBox.shrink();
            final sorted = [...ladders]..sort((a, b) => b.at.compareTo(a.at));
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(l10n.exposureLadders),
                ShortList(
                  children: [
                    for (final ladder in sorted)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.stairs_outlined),
                        title: Text(
                          ladder.fear,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          [
                            formatDate(context, ladder.at),
                            l10n.stepCount(ladder.steps.length),
                          ].join(', '),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => pushPage<void>(
                          context,
                          LadderPage(ladderId: ladder.id),
                        ),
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
