import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/evidence.dart';
import 'package:refuge/features/info/evidence_widgets.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class SourcesPage extends StatelessWidget {
  const SourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.about)),
      body: SelectionArea(
        child: PageBody(
          children: [
            Text(l10n.sourcesIntro, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text(
              kIsWeb ? l10n.notMedicalDeviceWeb : l10n.notMedicalDevice,
              style: theme.textTheme.bodyMedium,
            ),
            SectionTitle(l10n.inTheApp),
            for (final e in [...evidence, appsEvidence])
              Card.outlined(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: EvidenceDetails(evidence: e),
                ),
              ),
            SectionTitle(l10n.leftOut),
            Text(l10n.leftOutIntro, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            for (final item in excluded)
              Card.outlined(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title.of(context),
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(item.reason.of(context)),
                      if (item.references.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        References(item.references),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
