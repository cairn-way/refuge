import 'package:material_ui/material_ui.dart';

import 'package:refuge/l10n/app_localizations.dart';

Future<bool> confirm(
  BuildContext context,
  String message, {
  String? confirmLabel,
  String? cancelLabel,
}) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(cancelLabel ?? l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmLabel ?? l10n.delete),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

void showError(BuildContext context, Object error) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(AppLocalizations.of(context).storageError('$error')),
    ),
  );
}
