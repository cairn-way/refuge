import 'package:material_ui/material_ui.dart';

class ScaleSlider extends StatelessWidget {
  const ScaleSlider({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.lowLabel,
    required this.highLabel,
  });

  final String label;
  final int? value;
  final ValueChanged<int> onChanged;
  final String lowLabel;
  final String highLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: theme.textTheme.titleSmall)),
            Text(
              value?.toString() ?? '?',
              style: theme.textTheme.titleLarge?.copyWith(
                color: value == null
                    ? theme.colorScheme.outline
                    : theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        Slider(
          value: (value ?? 5).toDouble(),
          max: 10,
          divisions: 10,
          label: '${value ?? 5}',
          onChangeStart: (v) => onChanged(v.round()),
          onChanged: (v) => onChanged(v.round()),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(lowLabel, style: muted)),
              Flexible(
                child: Text(highLabel, style: muted, textAlign: TextAlign.end),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
