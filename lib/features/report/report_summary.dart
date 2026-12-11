import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/core/stats.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/features/crisis/day_status.dart';
import 'package:refuge/features/sleep/sleep_stats.dart';

class ReportData {
  const ReportData({
    required this.results,
    required this.crises,
    required this.dayChecks,
    required this.sleep,
    required this.activities,
  });

  final List<QuestionnaireResult> results;
  final List<CrisisEntry> crises;
  final List<DayCheck> dayChecks;
  final List<SleepEntry> sleep;
  final List<Activity> activities;
}

class ReportSummary {
  ReportSummary._({
    required this.from,
    required this.to,
    required this.results,
    required this.safetyFlags,
    required this.crises,
    required this.days,
    required this.months,
    required this.meltdowns,
    required this.shutdowns,
    required this.meanLoad,
    required this.meanFatigue,
    required this.topTriggers,
    required this.topFeelings,
    required this.sleep,
    required this.sleepLink,
    required this.activitiesDone,
    required this.activitiesPlanned,
  });

  factory ReportSummary.compute(
    ReportData data, {
    required DateTime from,
    required DateTime to,
  }) {
    bool inPeriod(DateTime d) => !d.isBefore(from) && !d.isAfter(to);
    int byDate(QuestionnaireResult a, QuestionnaireResult b) =>
        a.at.compareTo(b.at);

    final results = [
      for (final r in data.results)
        if (inPeriod(r.at) && questionnaireById(r.questionnaire) != null) r,
    ]..sort(byDate);
    final crises = [
      for (final c in data.crises)
        if (inPeriod(c.at)) c,
    ]..sort((a, b) => a.at.compareTo(b.at));
    final checks = [
      for (final c in data.dayChecks)
        if (inPeriod(c.day)) c,
    ];
    final sleep = [
      for (final s in data.sleep)
        if (inPeriod(s.night)) s,
    ];
    final activities = [
      for (final a in data.activities)
        if (inPeriod(a.plannedFor)) a,
    ];
    final statuses = dayStatuses(crises, checks).values;

    return ReportSummary._(
      from: from,
      to: to,
      results: results,
      safetyFlags: [
        for (final r in results)
          if (questionnaireById(r.questionnaire)!.flagsSafety(r.answers)) r.at,
      ],
      crises: crises,
      days: tallyDays(statuses),
      months: tallyByMonth(statuses),
      meltdowns: crises.where((c) => c.kind == CrisisKind.meltdown).length,
      shutdowns: crises.where((c) => c.kind == CrisisKind.shutdown).length,
      meanLoad: mean(crises.map((c) => c.sensoryLoad).nonNulls),
      meanFatigue: mean(crises.map((c) => c.fatigue).nonNulls),
      topTriggers: topCounts(crises.expand((c) => c.triggers)),
      topFeelings: topCounts(
        crises.expand((c) => [...c.emotions, ...c.bodySignals]),
        8,
      ),
      sleep: summarizeNights(sleep),
      sleepLink: crisisSleepLink(sleep, crises),
      activitiesDone: activities.where((a) => a.done).length,
      activitiesPlanned: activities.length,
    );
  }

  final DateTime from;
  final DateTime to;

  /// Results of known questionnaires, oldest first.
  final List<QuestionnaireResult> results;

  /// Dates of results with a positive safety item (PHQ-9 item 9).
  final List<DateTime> safetyFlags;

  /// Oldest first.
  final List<CrisisEntry> crises;
  final DayTally days;
  final Map<DateTime, DayTally> months;
  final int meltdowns;
  final int shutdowns;
  final double? meanLoad;
  final double? meanFatigue;
  final List<MapEntry<String, int>> topTriggers;
  final List<MapEntry<String, int>> topFeelings;
  final SleepSummary? sleep;
  final CrisisSleepLink? sleepLink;
  final int activitiesDone;
  final int activitiesPlanned;
}
