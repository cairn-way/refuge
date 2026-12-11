import 'package:refuge/data/models.dart';

/// The done activities that brought the most pleasure and mastery, one per
/// title. Empty until there are [minDone] of them, to avoid ranking noise.
List<Activity> bestActivities(
  List<Activity> done, {
  int minDone = 5,
  int take = 3,
}) {
  final rated = [
    for (final a in done)
      if (a.pleasure != null && a.mastery != null) a,
  ];
  if (rated.length < minDone) return const [];
  int total(Activity a) => a.pleasure! + a.mastery!;
  final byTitle = <String, Activity>{};
  for (final a in rated) {
    final key = a.title.trim().toLowerCase();
    final current = byTitle[key];
    if (current == null || total(a) > total(current)) byTitle[key] = a;
  }
  return (byTitle.values.toList()..sort((a, b) => total(b).compareTo(total(a))))
      .take(take)
      .toList();
}
