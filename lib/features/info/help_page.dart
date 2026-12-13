import 'package:material_ui/material_ui.dart';
import 'package:refuge/content/bilingual.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpLine {
  const HelpLine(this.name, this.number, this.description, {this.sms = false});

  final String name;
  final String number;
  final Bilingual description;
  final bool sms;

  Uri get uri =>
      Uri(scheme: sms ? 'sms' : 'tel', path: number.replaceAll(' ', ''));
}

const helpLines = [
  HelpLine(
    '3114',
    '3114',
    Bilingual(
      'Numéro national de prévention du suicide. Gratuit, 24 h/24, 7 j/7, pour vous ou pour un proche.',
      'French national suicide prevention line. Free, 24/7, for you or someone close to you.',
    ),
  ),
  HelpLine('SAMU', '15', Bilingual('Urgence médicale.', 'Medical emergency.')),
  HelpLine(
    '112',
    '112',
    Bilingual(
      "Numéro d'urgence européen, depuis n'importe quel pays de l'UE.",
      'European emergency number, from any EU country.',
    ),
  ),
  HelpLine(
    '114',
    '114',
    Bilingual(
      'Urgences par SMS, pour les personnes sourdes, malentendantes ou qui ne peuvent pas parler.',
      'Emergencies by text, for people who are deaf, hard of hearing or unable to speak.',
    ),
    sms: true,
  ),
  HelpLine(
    'SOS Amitié',
    '09 72 39 40 50',
    Bilingual(
      'Écoute anonyme, 24 h/24, quand on a besoin de parler.',
      'Anonymous listening line, 24/7, when you need to talk.',
    ),
  ),
];

Future<void> openHelp(BuildContext context) =>
    pushPage<void>(context, const HelpPage());

/// Opens the help lines. It needs no stored data, so it stays usable when
/// the database cannot be opened.
class HelpButton extends StatelessWidget {
  const HelpButton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FilledButton.tonalIcon(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.errorContainer,
        foregroundColor: scheme.onErrorContainer,
      ),
      onPressed: () => openHelp(context),
      icon: const Icon(Icons.call, size: 18),
      label: Text(AppLocalizations.of(context).getHelp),
    );
  }
}

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.getHelp)),
      body: PageBody(
        children: [
          Text(l10n.helpIntro, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          for (final line in helpLines)
            ActionCard(
              outlined: true,
              title: line.name,
              body: line.description.of(context),
              actions: [
                FilledButton.tonalIcon(
                  onPressed: () => launchUrl(line.uri),
                  icon: Icon(line.sms ? Icons.sms_outlined : Icons.call),
                  label: Text(
                    line.sms
                        ? l10n.textNumber(line.number)
                        : l10n.callNumber(line.number),
                  ),
                ),
              ],
            ),
          const SizedBox(height: 8),
          Text(l10n.helpAbroad, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}

class CrisisCard extends StatelessWidget {
  const CrisisCard({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card.filled(
      color: scheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message, style: TextStyle(color: scheme.onErrorContainer)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => launchUrl(helpLines.first.uri),
                  icon: const Icon(Icons.call),
                  label: Text(l10n.callNumber(helpLines.first.number)),
                ),
                OutlinedButton(
                  onPressed: () => openHelp(context),
                  child: Text(l10n.allHelpLines),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
