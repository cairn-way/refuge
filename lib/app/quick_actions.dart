import 'package:flutter/services.dart';
import 'package:quick_actions/quick_actions.dart';

import 'package:refuge/l10n/app_localizations.dart';

/// Long-press shortcuts on the launcher icon. The icon names are Android
/// drawables in android/app/src/main/res/drawable.
enum Shortcut {
  plan('ic_shortcut_plan'),
  help('ic_shortcut_help'),
  breathe('ic_shortcut_breathe');

  const Shortcut(this.icon);

  final String icon;

  String title(AppLocalizations l10n) => switch (this) {
    plan => l10n.crisisPlan,
    help => l10n.getHelp,
    breathe => l10n.navBreathe,
  };
}

Future<void> setUpShortcuts(
  AppLocalizations l10n,
  void Function(Shortcut shortcut) onSelected,
) async {
  const actions = QuickActions();
  try {
    await actions.initialize(
      (type) => onSelected(Shortcut.values.byName(type)),
    );
    await actions.setShortcutItems([
      for (final s in Shortcut.values)
        ShortcutItem(type: s.name, localizedTitle: s.title(l10n), icon: s.icon),
    ]);
  } on MissingPluginException {
    // Widget tests and desktop builds have no shortcut support.
  }
}
