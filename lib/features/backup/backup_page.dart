import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/backup.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  var _busy = false;

  void _tell(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<T?> _working<T>(Future<T> Function() task) async {
    setState(() => _busy = true);
    try {
      return await task();
    } on BackupException catch (e) {
      final l10n = AppLocalizations.of(context);
      _tell(
        e.error == BackupError.wrongPassword
            ? l10n.wrongPassword
            : l10n.invalidBackup,
      );
      return null;
    } catch (e) {
      if (mounted) showError(context, e);
      return null;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _create() async {
    final l10n = AppLocalizations.of(context);
    final password = await showDialog<String>(
      context: context,
      builder: (_) => const _PasswordDialog(confirm: true),
    );
    if (password == null) return;
    final bytes = await _working(
      () =>
          exportData(ref.read(databaseProvider))
              .then((data) => const BackupCodec().encode(data, password)),
    );
    if (bytes == null) return;
    final uri = await FilePicker.saveFile(
      fileName: 'refuge-${dayKey(DateTime.now())}.refuge',
      bytes: bytes,
    );
    if (uri != null) _tell(l10n.backupSaved);
  }

  Future<void> _restore() async {
    final l10n = AppLocalizations.of(context);
    final file = await FilePicker.pickFile();
    if (file == null || !mounted) return;
    final bytes = await file.xFile.readAsBytes();
    if (!mounted) return;
    final password = await showDialog<String>(
      context: context,
      builder: (_) => const _PasswordDialog(confirm: false),
    );
    if (password == null) return;
    final data = await _working(
      () => const BackupCodec().decode(bytes, password),
    );
    if (data == null || !mounted) return;
    if (!await confirm(
      context,
      l10n.restoreWarning,
      confirmLabel: l10n.restore,
    )) {
      return;
    }
    await importData(ref.read(databaseProvider), data);
    invalidateStoredData(ref);
    _tell(l10n.restoreDone);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.backup)),
      body: PageBody(
        children: [
          IntroCard(text: l10n.backupIntro),
          const SizedBox(height: 16),
          if (_busy) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 8),
            Text(l10n.backupWorking),
            const SizedBox(height: 16),
          ],
          FilledButton.icon(
            onPressed: _busy ? null : _create,
            icon: const Icon(Icons.save_alt),
            label: Text(l10n.createBackup),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _busy ? null : _restore,
            icon: const Icon(Icons.restore),
            label: Text(l10n.restoreBackup),
          ),
        ],
      ),
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog({required this.confirm});

  final bool confirm;

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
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
