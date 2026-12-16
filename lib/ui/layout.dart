import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/smooth_scroll.dart';

const maxContentWidth = 720.0;

/// Room left under the last item so a floating action button never hides it.
const fabClearance = 96.0;

class PageBody extends StatefulWidget {
  const PageBody({super.key, required this.children, this.bottomPadding = 16});

  final List<Widget> children;
  final double bottomPadding;

  @override
  State<PageBody> createState() => _PageBodyState();
}

class _PageBodyState extends State<PageBody> {
  final _controller = wheelScrollsInSteps ? SmoothScrollController() : null;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = max(16.0, (constraints.maxWidth - maxContentWidth) / 2);
        return ListView(
          controller: _controller,
          padding: EdgeInsets.fromLTRB(side, 16, side, widget.bottomPadding),
          children: widget.children,
        );
      },
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.info});

  final String text;

  /// A note on how to read the section, opened from an icon beside the title.
  final String? info;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium;
    return Padding(
      padding: EdgeInsets.only(top: info == null ? 24 : 12, bottom: 8),
      child: info == null
          ? Text(text, style: style)
          : Row(
              children: [
                Flexible(child: Text(text, style: style)),
                InfoButton(title: text, text: info!),
              ],
            ),
    );
  }
}

class InfoButton extends StatelessWidget {
  const InfoButton({super.key, required this.text, this.title});

  final String text;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context).moreInfo,
      icon: const Icon(Icons.info_outline, size: 20),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) {
          final theme = Theme.of(context);
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title case final title?) ...[
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                  ],
                  Text(text, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class IntroCard extends StatefulWidget {
  const IntroCard({super.key, required this.text, this.collapsed = false});

  final String text;

  /// Once the tool has been used, the explanation waits behind a button.
  final bool collapsed;

  @override
  State<IntroCard> createState() => _IntroCardState();
}

class _IntroCardState extends State<IntroCard> {
  var _open = false;

  @override
  Widget build(BuildContext context) {
    if (widget.collapsed && !_open) {
      return Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => setState(() => _open = true),
          icon: const Icon(Icons.info_outline),
          label: Text(AppLocalizations.of(context).howItWorks),
        ),
      );
    }
    return Card.filled(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(widget.text, style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}

class FormStep extends StatelessWidget {
  const FormStep(this.text, {super.key, this.number, this.hint});

  final String text;
  final int? number;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number == null ? text : '$number. $text',
            style: theme.textTheme.titleMedium,
          ),
          if (hint case final hint?) ...[
            const SizedBox(height: 4),
            Text(hint, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    super.key,
    required this.title,
    this.body,
    this.actions = const [],
    this.outlined = false,
    this.color,
  });

  final String title;
  final String? body;
  final List<Widget> actions;
  final bool outlined;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final content = Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          if (body case final body?) ...[
            const SizedBox(height: 8),
            Text(body, style: theme.textTheme.bodyMedium),
          ],
          if (actions.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: actions),
          ],
        ],
      ),
    );
    return outlined
        ? Card.outlined(color: color, child: content)
        : Card.filled(color: color, child: content);
  }
}

/// The main action of a form, kept in reach below it and lined up with the
/// right edge of the content column.
class BottomAction extends StatelessWidget {
  const BottomAction({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = max(16.0, (constraints.maxWidth - maxContentWidth) / 2);
          return Padding(
            padding: EdgeInsets.fromLTRB(side, 8, side, 16),
            child: Align(
              alignment: Alignment.centerRight,
              heightFactor: 1,
              child: FilledButton.icon(
                onPressed: onPressed,
                icon: Icon(icon),
                label: Text(label),
              ),
            ),
          );
        },
      ),
    );
  }
}
