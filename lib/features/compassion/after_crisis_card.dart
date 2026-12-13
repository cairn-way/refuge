import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/compassion/compassion_edit_page.dart';
import 'package:refuge/features/compassion/compassion_offer.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

/// Offers the exercise after a recent crisis, until it is done or declined.
class AfterCrisisCard extends ConsumerWidget {
  const AfterCrisisCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final crises = ref.watch(crisisEntriesProvider).value;
    final notes = ref.watch(compassionNotesProvider).value;
    final offer = ref.watch(compassionOfferProvider).value;
    if (crises == null || notes == null || offer == null) {
      return const SizedBox.shrink();
    }
    final crisis = crisisToFollowUp(
      crises: crises,
      notes: notes,
      declinedUpTo: offer.declinedUpTo,
      now: DateTime.now(),
    );
    if (crisis == null) return const SizedBox.shrink();
    return ActionCard(
      outlined: true,
      title: l10n.afterCrisisTitle,
      body: l10n.afterCrisisBody,
      actions: [
        FilledButton.tonal(
          onPressed: () =>
              pushPage<void>(context, CompassionEditPage(crisis: crisis)),
          child: Text(l10n.afterCrisisTry),
        ),
        OutlinedButton(
          onPressed: () => ref
              .read(compassionOfferProvider.notifier)
              .save(CompassionOffer(declinedUpTo: crisis.at)),
          child: Text(l10n.notThisTime),
        ),
      ],
    );
  }
}
