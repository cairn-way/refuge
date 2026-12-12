import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/backup.dart';
import 'package:refuge/data/connection/store.dart';
import 'package:refuge/features/backup/backup_file.dart';
import 'package:refuge/features/info/help_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

typedef BackupPicker = Future<BackupFile?> Function(BuildContext context);

/// Shown instead of the app when the stored data cannot be opened.
class RecoveryPage extends StatefulWidget {
  const RecoveryPage({
    super.key,
    required this.failure,
    required this.onRetry,
    this.onStartOver,
    this.onRestore,
    this.pickBackup = askForBackup,
  });

  final Object failure;
  final VoidCallback onRetry;
  final VoidCallback? onStartOver;
  final ValueChanged<Map<String, Object?>>? onRestore;
  final BackupPicker pickBackup;

  @override
  State<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends State<RecoveryPage> {
  var _busy = false;

  bool get _keyStoreSilent => switch (widget.failure) {
    KeyException(problem: KeyProblem.unreadable) => true,
    _ => false,
  };

  String _cause(AppLocalizations l10n) => switch (widget.failure) {
    KeyException(problem: KeyProblem.unreadable) => l10n.recoveryKeyUnreadable,
    KeyException(problem: KeyProblem.lost) => l10n.recoveryKeyLost,
    _ => l10n.recoveryUnreadable,
  };

  Future<void> _restore() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final file = await widget.pickBackup(context);
    if (file == null || !mounted) return;
    setState(() => _busy = true);
    final Map<String, Object?> data;
    try {
      data = await const BackupCodec().decode(file.bytes, file.password);
    } on BackupException catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(backupErrorMessage(l10n, e))),
      );
      return;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    if (await confirm(
      context,
      l10n.restoreWarning,
      confirmLabel: l10n.restore,
    )) {
      widget.onRestore!(data);
    }
  }

  Future<void> _startOver() async {
    final l10n = AppLocalizations.of(context);
    final question = _keyStoreSilent
        ? '${l10n.startOverQuestion}\n\n${l10n.startOverKeyWarning}'
        : l10n.startOverQuestion;
    if (await confirm(context, question, confirmLabel: l10n.startOver)) {
      widget.onStartOver!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final canRestore = widget.onRestore != null;
    // Trying again only helps while the key store is not answering.
    final retryFirst = _keyStoreSilent || !canRestore;
    Widget action({
      required bool primary,
      required VoidCallback onPressed,
      required IconData icon,
      required String label,
    }) {
      final run = _busy ? null : onPressed;
      return primary
          ? FilledButton.icon(
              onPressed: run,
              icon: Icon(icon),
              label: Text(label),
            )
          : OutlinedButton.icon(
              onPressed: run,
              icon: Icon(icon),
              label: Text(label),
            );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [
          Padding(padding: EdgeInsets.only(right: 12), child: HelpButton()),
        ],
      ),
      body: PageBody(
        children: [
          Text(l10n.recoveryTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(_cause(l10n), style: theme.textTheme.bodyLarge),
          if (canRestore || widget.onStartOver != null) ...[
            const SizedBox(height: 12),
            Text(l10n.recoveryOptions, style: theme.textTheme.bodyLarge),
          ],
          const SizedBox(height: 24),
          if (_busy) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 16),
          ],
          action(
            primary: retryFirst,
            onPressed: widget.onRetry,
            icon: Icons.refresh,
            label: l10n.retry,
          ),
          if (canRestore) ...[
            const SizedBox(height: 8),
            action(
              primary: !retryFirst,
              onPressed: _restore,
              icon: Icons.restore,
              label: l10n.restoreBackup,
            ),
          ],
          if (widget.onStartOver != null) ...[
            const SizedBox(height: 8),
            action(
              primary: false,
              onPressed: _startOver,
              icon: Icons.restart_alt,
              label: l10n.startOver,
            ),
          ],
          const SizedBox(height: 24),
          SelectableText(
            l10n.recoveryDetail('${widget.failure}'),
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
