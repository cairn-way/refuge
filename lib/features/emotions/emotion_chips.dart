import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/emotions.dart';

class EmotionChips extends StatelessWidget {
  const EmotionChips({super.key, required this.ids, this.onDeleted});

  final List<String> ids;
  final ValueChanged<String>? onDeleted;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final id in ids)
          InputChip(
            label: Text(emotionLabel(context, id)),
            backgroundColor: coreOf(id)?.color.withValues(alpha: 0.5),
            onDeleted: onDeleted == null ? null : () => onDeleted!(id),
          ),
      ],
    );
  }
}
