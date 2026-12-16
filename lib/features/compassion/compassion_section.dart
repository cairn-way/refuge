import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/compassion/compassion_edit_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class CompassionSection extends ConsumerWidget {
  const CompassionSection({super.key});

  String _title(CompassionNote note) => [
    note.toSelf,
    note.toFriend,
    note.selfTalk,
    note.event,
  ].firstWhere((text) => text.isNotEmpty, orElse: () => '');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ActionCard(
          outlined: true,
          title: l10n.selfCompassion,
          body: l10n.compassionCardHint,
          actions: [
            OutlinedButton.icon(
              onPressed: () =>
                  pushPage<void>(context, const CompassionEditPage()),
              icon: const Icon(Icons.favorite_outline),
              label: Text(l10n.compassionWrite),
            ),
          ],
        ),
        AsyncBody(
          value: ref.watch(compassionNotesProvider),
          builder: (notes) {
            if (notes.isEmpty) return const SizedBox.shrink();
            final sorted = [...notes]..sort((a, b) => b.at.compareTo(a.at));
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(l10n.compassionNotes),
                ShortList(
                  children: [
                    for (final note in sorted)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.favorite_outline),
                        title: Text(
                          _title(note),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          [
                            formatDate(context, note.at),
                            if (note.blameBefore case final before?)
                              note.blameAfter == null
                                  ? '$before'
                                  : l10n.stressChange(before, note.blameAfter!),
                          ].join(', '),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => pushPage<void>(
                          context,
                          CompassionEditPage(note: note),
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
