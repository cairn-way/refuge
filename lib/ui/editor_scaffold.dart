import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/dialogs.dart';
import 'package:refuge/ui/layout.dart';

/// The frame of every editor: a delete action when the entry exists, the
/// form, and a save button that stays in reach. Both actions close the page
/// once the write has succeeded. Leaving any other way asks first when the
/// form is no longer what the page opened with.
class EditorScaffold extends StatefulWidget {
  const EditorScaffold({
    super.key,
    required this.title,
    required this.children,
    required this.values,
    required this.onSave,
    this.canSave = true,
    this.onDelete,
    this.deleteQuestion,
  });

  final String title;
  final List<Widget> children;

  /// What saving would write, as a flat list.
  final List<Object?> Function() values;
  final Future<void> Function() onSave;
  final bool canSave;
  final Future<void> Function()? onDelete;
  final String? deleteQuestion;

  @override
  State<EditorScaffold> createState() => _EditorScaffoldState();
}

class _EditorScaffoldState extends State<EditorScaffold> {
  late final List<Object?> _opened;

  @override
  void initState() {
    super.initState();
    _opened = widget.values();
  }

  Future<void> _run(Future<void> Function() action) async {
    final navigator = Navigator.of(context);
    try {
      await action();
      navigator.pop();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  Future<void> _delete() async {
    final question = widget.deleteQuestion;
    if (question != null && !await confirm(context, question)) return;
    if (mounted) await _run(widget.onDelete!);
  }

  Future<void> _leave() async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    if (listEquals(_opened, widget.values()) ||
        await confirm(
          context,
          l10n.unsavedQuestion,
          confirmLabel: l10n.leave,
          cancelLabel: l10n.stay,
        )) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          actions: [
            if (widget.onDelete != null)
              IconButton(
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline),
                onPressed: _delete,
              ),
          ],
        ),
        bottomNavigationBar: BottomAction(
          label: l10n.save,
          icon: Icons.check,
          onPressed: widget.canSave ? () => _run(widget.onSave) : null,
        ),
        body: PageBody(children: widget.children),
      ),
    );
  }
}
