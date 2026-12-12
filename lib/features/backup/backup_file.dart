import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/backup.dart';
import 'package:refuge/l10n/app_localizations.dart';

typedef BackupFile = ({Uint8List bytes, String password});

/// Lets the user choose a backup file and type its password.
Future<BackupFile?> askForBackup(BuildContext context) async {
  final file = await FilePicker.pickFile();
  if (file == null || !context.mounted) return null;
  final bytes = await file.xFile.readAsBytes();
  if (!context.mounted) return null;
  final password = await showDialog<String>(
    context: context,
    builder: (_) => const BackupPasswordDialog(confirm: false),
  );
  return password == null ? null : (bytes: bytes, password: password);
}

String backupErrorMessage(AppLocalizations l10n, BackupException e) =>
    e.error == BackupError.wrongPassword
    ? l10n.wrongPassword
    : l10n.invalidBackup;

class BackupPasswordDialog extends StatefulWidget {
  const BackupPasswordDialog({super.key, required this.confirm});

  final bool confirm;

  @override
  State<BackupPasswordDialog> createState() => _BackupPasswordDialogState();
}

class _BackupPasswordDialogState extends State<BackupPasswordDialog> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _again = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _again.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.currentState!.validate()) Navigator.pop(context, _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      content: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _password,
              obscureText: true,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l10n.backupPassword,
                helperText: widget.confirm ? l10n.backupPasswordHint : null,
                helperMaxLines: 3,
              ),
              validator: (v) => widget.confirm && (v ?? '').length < 8
                  ? l10n.passwordTooShort
                  : null,
              onFieldSubmitted: widget.confirm ? null : (_) => _submit(),
            ),
            if (widget.confirm)
              TextFormField(
                controller: _again,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.backupPasswordConfirm,
                ),
                validator: (v) =>
                    v != _password.text ? l10n.passwordMismatch : null,
                onFieldSubmitted: (_) => _submit(),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(widget.confirm ? l10n.createBackup : l10n.restore),
        ),
      ],
    );
  }
}
