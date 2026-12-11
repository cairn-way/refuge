import 'package:refuge/data/models.dart';

/// What happened on one day. A crisis wins over a calm or hard mark.
class DayStatus {
  const DayStatus({required this.day, this.crises = const [], this.check});

  final DateTime day;
  final List<CrisisEntry> crises;
  final DayCheck? check;

  bool get isEmpty => crises.isEmpty && check == null;

  /// The mark of a day without crisis, if any.
  DayMood? get mood => crises.isEmpty ? check?.mood : null;
}

Map<String, DayStatus> dayStatuses(
  List<CrisisEntry> entries,
  List<DayCheck> checks,
) {
  final crises = <String, List<CrisisEntry>>{};
  for (final e in entries) {
    (crises[dayKey(e.at)] ??= []).add(e);
  }
  final checksByDay = {for (final c in checks) c.id: c};
  return {
    for (final key in {...crises.keys, ...checksByDay.keys})
      key: DayStatus(
        day: DateTime.parse(key),
        crises: crises[key] ?? const [],
        check: checksByDay[key],
      ),
  };
}

typedef DayTally = ({int crises, int crisisDays, int good, int hard});

DayTally tallyDays(Iterable<DayStatus> days) {
  var crises = 0, crisisDays = 0, good = 0, hard = 0;
  for (final d in days) {
    crises += d.crises.length;
    if (d.crises.isNotEmpty) crisisDays++;
    switch (d.mood) {
      case DayMood.good:
        good++;
      case DayMood.hard:
        hard++;
      case null:
    }
  }
  return (crises: crises, crisisDays: crisisDays, good: good, hard: hard);
}

/// Tallies per calendar month, oldest first.
Map<DateTime, DayTally> tallyByMonth(Iterable<DayStatus> days) {
  final byMonth = <DateTime, List<DayStatus>>{};
  for (final d in days) {
    (byMonth[DateTime(d.day.year, d.day.month)] ??= []).add(d);
  }
  final months = byMonth.keys.toList()..sort();
  return {for (final m in months) m: tallyDays(byMonth[m]!)};
}

/// Empty cells before day 1 in a week row starting on [firstWeekday]
/// (0 = Sunday, as in MaterialLocalizations.firstDayOfWeekIndex).
int leadingBlankDays(DateTime month, int firstWeekday) =>
    (DateTime(month.year, month.month).weekday % 7 - firstWeekday) % 7;
