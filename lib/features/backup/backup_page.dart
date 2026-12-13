import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/backup.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/backup/backup_file.dart';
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
      _tell(backupErrorMessage(AppLocalizations.of(context), e));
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
      builder: (_) => const BackupPasswordDialog(confirm: true),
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
    final file = await askForBackup(context);
    if (file == null || !mounted) return;
    final data = await _working(
      () => const BackupCodec().decode(file.bytes, file.password),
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
