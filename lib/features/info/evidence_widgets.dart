import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/evidence.dart';
import 'package:refuge/l10n/app_localizations.dart';

class EvidenceDetails extends StatelessWidget {
  const EvidenceDetails({super.key, required this.evidence});

  final Evidence evidence;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(evidence.title.of(context), style: theme.textTheme.titleMedium),
        EvidenceLevelChip(evidence.level),
        const SizedBox(height: 8),
        Text(evidence.summary.of(context), style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        References(evidence.references),
      ],
    );
  }
}

class References extends StatelessWidget {
  const References(this.references, {super.key});

  final List<String> references;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final reference in references)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(reference, style: style),
          ),
      ],
    );
  }
}

class EvidenceLevelChip extends StatelessWidget {
  const EvidenceLevelChip(this.level, {super.key});

  final EvidenceLevel level;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final (label, background, foreground) = switch (level) {
      EvidenceLevel.strong => (
        l10n.evidenceStrong,
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
      ),
      EvidenceLevel.moderate => (
        l10n.evidenceModerate,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      EvidenceLevel.limited => (
        l10n.evidenceLimited,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      EvidenceLevel.validatedMeasure => (
        l10n.evidenceMeasure,
        scheme.surfaceContainerHighest,
        scheme.onSurface,
      ),
      EvidenceLevel.clinicalConsensus => (
        l10n.evidenceConsensus,
        scheme.surfaceContainerHigh,
        scheme.onSurfaceVariant,
      ),
    };
    return Chip(
      label: Text(label, style: TextStyle(color: foreground)),
      backgroundColor: background,
      side: BorderSide.none,
      visualDensity: VisualDensity.compact,
    );
  }
}
