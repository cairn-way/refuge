import 'package:material_ui/material_ui.dart';

import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/dialogs.dart';
import 'package:refuge/ui/layout.dart';

/// The frame of every editor: a delete action when the entry exists, the
/// form, and a save button that stays in reach. Both actions close the page
/// once the write has succeeded.
class EditorScaffold extends StatelessWidget {
  const EditorScaffold({
    super.key,
    required this.title,
    required this.children,
    required this.onSave,
    this.canSave = true,
    this.onDelete,
    this.deleteQuestion,
  });

  final String title;
  final List<Widget> children;
  final Future<void> Function() onSave;
  final bool canSave;
  final Future<void> Function()? onDelete;
  final String? deleteQuestion;

  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    final navigator = Navigator.of(context);
    try {
      await action();
      navigator.pop();
    } catch (error) {
      if (context.mounted) showError(context, error);
    }
  }

  Future<void> _delete(BuildContext context) async {
    final question = deleteQuestion;
    if (question != null && !await confirm(context, question)) return;
    if (context.mounted) await _run(context, onDelete!);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          if (onDelete != null)
            IconButton(
              tooltip: l10n.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(context),
            ),
        ],
      ),
      bottomNavigationBar: BottomAction(
        label: l10n.save,
        icon: Icons.check,
        onPressed: canSave ? () => _run(context, onSave) : null,
      ),
      body: PageBody(children: children),
    );
  }
}
