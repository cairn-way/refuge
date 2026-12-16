import 'package:material_ui/material_ui.dart';

import 'package:refuge/l10n/app_localizations.dart';

const shortListLength = 5;

/// The most recent entries of a history, with the rest a tap away.
class ShortList extends StatefulWidget {
  const ShortList({super.key, required this.children});

  final List<Widget> children;

  @override
  State<ShortList> createState() => _ShortListState();
}

class _ShortListState extends State<ShortList> {
  var _all = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = widget.children;
    final long = items.length > shortListLength;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...(_all || !long ? items : items.take(shortListLength)),
        if (long)
          TextButton(
            onPressed: () => setState(() => _all = !_all),
            child: Text(_all ? l10n.seeLess : l10n.seeAll(items.length)),
          ),
      ],
    );
  }
}
