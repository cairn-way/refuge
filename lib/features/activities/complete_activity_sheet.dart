import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class CompleteActivitySheet extends StatefulWidget {
  const CompleteActivitySheet(this.activity, {super.key});

  final Activity activity;

  @override
  State<CompleteActivitySheet> createState() => CompleteActivitySheetState();
}

class CompleteActivitySheetState extends State<CompleteActivitySheet> {
  late int? _pleasure = widget.activity.pleasure;
  late int? _mastery = widget.activity.mastery;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.activity.title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ScaleSlider(
            label: l10n.pleasure,
            value: _pleasure,
            onChanged: (v) => setState(() => _pleasure = v),
            lowLabel: l10n.none,
            highLabel: l10n.pleasureHigh,
          ),
          const SizedBox(height: 16),
          ScaleSlider(
            label: l10n.mastery,
            value: _mastery,
            onChanged: (v) => setState(() => _mastery = v),
            lowLabel: l10n.none,
            highLabel: l10n.masteryHigh,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(
              widget.activity.complete(
                at: widget.activity.doneAt ?? DateTime.now(),
                pleasure: _pleasure,
                mastery: _mastery,
              ),
            ),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }
}
