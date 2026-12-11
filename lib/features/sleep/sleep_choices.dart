import 'package:refuge/l10n/app_localizations.dart';

/// One value per answer bucket, roughly its middle, so means stay meaningful.
const latencyChoices = [5, 15, 30, 50, 75, 120];

/// The last choice stands for "3 or more".
const awakeningChoices = [0, 1, 2, 3];

String latencyLabel(AppLocalizations l10n, int minutes) => switch (minutes) {
  5 => l10n.latencyUnder10,
  15 => l10n.latency10to20,
  30 => l10n.latency20to40,
  50 => l10n.latency40to60,
  75 => l10n.latency60to90,
  _ => l10n.latencyOver90,
};

String awakeningLabel(AppLocalizations l10n, int count) =>
    count == awakeningChoices.last ? l10n.threeOrMore : '$count';
