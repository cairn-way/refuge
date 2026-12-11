import 'package:refuge/core/stats.dart';
import 'package:refuge/data/models.dart';

/// Latency choice from which falling asleep counts as slow: the "20 to 40
/// minutes" bucket, since CBT-I treats over 20 minutes as a problem.
const slowLatency = 30;
const frequentAwakenings = 2;
const summaryWindow = Duration(days: 14);

/// Fewer nights than this on either side gives a comparison too noisy to show.
const minNightsForLink = 3;

const _minutesPerDay = 24 * 60;

class SleepSummary {
  const SleepSummary({
    required this.nights,
    required this.bedTime,
    required this.wakeTime,
    required this.inBed,
    required this.asleep,
    required this.quality,
    required this.slowNights,
    required this.wokenNights,
  });

  final int nights;

  /// Minutes since midnight, like [SleepEntry.bedTime].
  final int bedTime;
  final int wakeTime;
  final int inBed;
  final int asleep;
  final double quality;
  final int slowNights;
  final int wokenNights;
}

SleepSummary? summarizeNights(List<SleepEntry> nights) {
  if (nights.isEmpty) return null;
  int meanOf(int Function(SleepEntry e) f) => mean(nights.map(f))!.round();
  return SleepSummary(
    nights: nights.length,
    // A bedtime after midnight is later than 23:00, not earlier.
    bedTime:
        meanOf(
          (e) => e.bedTime < _minutesPerDay ~/ 2
              ? e.bedTime + _minutesPerDay
              : e.bedTime,
        ) %
        _minutesPerDay,
    wakeTime: meanOf((e) => e.wakeTime),
    inBed: meanOf((e) => e.minutesInBed),
    asleep: meanOf((e) => e.minutesAsleep),
    quality: mean(nights.map((e) => e.quality))!,
    slowNights: nights.where((e) => e.latency >= slowLatency).length,
    wokenNights: nights.where((e) => e.awakenings >= frequentAwakenings).length,
  );
}

SleepSummary? summarizeRecent(List<SleepEntry> entries, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final since = today.subtract(summaryWindow);
  return summarizeNights([
    for (final e in entries)
      if (e.night.isAfter(since)) e,
  ]);
}

typedef CrisisSleepLink = ({
  double before,
  int beforeCount,
  double other,
  int otherCount,
});

/// Mean sleep quality of nights that ended on a crisis day, and of the others.
CrisisSleepLink? crisisSleepLink(
  List<SleepEntry> sleep,
  List<CrisisEntry> crises,
) {
  final crisisDays = {for (final c in crises) dayKey(c.at)};
  final before = [
    for (final s in sleep)
      if (crisisDays.contains(s.id)) s.quality,
  ];
  final other = [
    for (final s in sleep)
      if (!crisisDays.contains(s.id)) s.quality,
  ];
  if (before.length < minNightsForLink || other.length < minNightsForLink) {
    return null;
  }
  return (
    before: mean(before)!,
    beforeCount: before.length,
    other: mean(other)!,
    otherCount: other.length,
  );
}
