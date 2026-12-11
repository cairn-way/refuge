import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/crisis/day_sheet.dart';
import 'package:refuge/features/crisis/day_status.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

extension DayStatusColor on DayStatus {
  Color? color(ColorScheme scheme) {
    if (crises.isNotEmpty) return scheme.error;
    return switch (mood) {
      DayMood.good => AppColors.goodDay,
      DayMood.hard => AppColors.hardDay,
      null => null,
    };
  }
}

final dayStatusesProvider = FutureProvider<Map<String, DayStatus>>(
  (ref) async => dayStatuses(
    await ref.watch(crisisEntriesProvider.future),
    await ref.watch(dayChecksProvider.future),
  ),
);

class CrisisCalendar extends ConsumerStatefulWidget {
  const CrisisCalendar({super.key});

  @override
  ConsumerState<CrisisCalendar> createState() => _CrisisCalendarState();
}

class _CrisisCalendarState extends ConsumerState<CrisisCalendar> {
  var _month = DateTime(DateTime.now().year, DateTime.now().month);

  bool get _isCurrentMonth {
    final now = DateTime.now();
    return _month.year == now.year && _month.month == now.month;
  }

  void _shift(int months) =>
      setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final material = MaterialLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final today = DateUtils.dateOnly(DateTime.now());
    final firstWeekday = material.firstDayOfWeekIndex;
    final days = [
      for (
        var d = 1;
        d <= DateUtils.getDaysInMonth(_month.year, _month.month);
        d++
      )
        DateTime(_month.year, _month.month, d),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: material.previousMonthTooltip,
              onPressed: () => _shift(-1),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                DateFormat.yMMMM(locale).format(_month),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall,
              ),
            ),
            IconButton(
              tooltip: material.nextMonthTooltip,
              onPressed: _isCurrentMonth ? null : () => _shift(1),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Center(
                  child: Text(
                    material.narrowWeekdays[(firstWeekday + i) % 7],
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        AsyncBody(
          value: ref.watch(dayStatusesProvider),
          builder: (statuses) {
            final month = [
              for (final day in days)
                statuses[dayKey(day)] ?? DayStatus(day: day),
            ];
            final tally = tallyDays(month);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GridView.count(
                  crossAxisCount: 7,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                  children: [
                    for (
                      var i = 0;
                      i < leadingBlankDays(_month, firstWeekday);
                      i++
                    )
                      const SizedBox.shrink(),
                    for (final status in month)
                      _DayCell(
                        status: status,
                        today: today,
                        onTap: () => showDaySheet(context, ref, status),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  children: [
                    _Legend(
                      color: AppColors.goodDay,
                      label: '${l10n.legendGood} (${tally.good})',
                    ),
                    _Legend(
                      color: AppColors.hardDay,
                      label: '${l10n.legendHard} (${tally.hard})',
                    ),
                    _Legend(
                      color: scheme.error,
                      label: '${l10n.legendCrisis} (${tally.crises})',
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.status,
    required this.today,
    required this.onTap,
  });

  final DayStatus status;
  final DateTime today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final day = status.day;
    final color = status.color(scheme);
    final future = day.isAfter(today);
    final isToday = DateUtils.isSameDay(day, today);
    return Material(
      color: color?.withValues(alpha: 0.35) ?? Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: isToday
            ? BorderSide(color: scheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: future ? null : onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              '${day.day}',
              style: TextStyle(
                color: future ? scheme.onSurface.withValues(alpha: 0.38) : null,
                fontWeight: isToday ? FontWeight.bold : null,
              ),
            ),
            if (status.crises.length > 1)
              Positioned(
                right: 4,
                top: 2,
                child: Text(
                  '${status.crises.length}',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(3),
        ),
      ),
      const SizedBox(width: 6),
      Text(label, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}
