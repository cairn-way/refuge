import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:refuge/data/models.dart';
import 'package:refuge/features/report/report_pdf.dart';
import 'package:refuge/features/report/report_summary.dart';
import 'package:refuge/l10n/app_localizations.dart';

void main() {
  final now = DateTime(2026, 12, 9, 12);
  DateTime d(int daysAgo, [int hour = 15]) =>
      DateTime(now.year, now.month, now.day - daysAgo, hour);

  test('the report renders with sample data', () async {
    await initializeDateFormatting('fr');
    final data = ReportData(
      results: [
        QuestionnaireResult(
          id: '1',
          at: d(40),
          questionnaire: 'phq9',
          answers: const [2, 2, 1, 2, 1, 1, 2, 1, 1],
        ),
        QuestionnaireResult(
          id: '2',
          at: d(10),
          questionnaire: 'phq9',
          answers: const [1, 1, 1, 1, 0, 1, 1, 0, 0],
        ),
        QuestionnaireResult(
          id: '3',
          at: d(10),
          questionnaire: 'gad7',
          answers: const [2, 2, 1, 2, 1, 1, 2],
        ),
        QuestionnaireResult(
          id: '4',
          at: d(30),
          questionnaire: 'aq10',
          answers: const [0, 1, 1, 0, 1, 1, 0, 0, 1, 0],
        ),
      ],
      crises: [
        for (final (i, ago) in [3, 8, 15, 22, 41, 50].indexed)
          CrisisEntry(
            id: '$i',
            at: d(ago),
            kind: i.isEven ? CrisisKind.meltdown : CrisisKind.shutdown,
            triggers: i.isEven
                ? const ['noise', 'crowd']
                : const ['social', 'demands'],
            sensoryLoad: 6 + i % 4,
            fatigue: 5 + i % 3,
            situation: 'Supermarché le samedi, beaucoup de monde',
            warningSigns: 'Mâchoire serrée, plus envie de parler',
            helped: 'Casque et sortir dehors',
            madeWorse: 'Les questions',
            emotions: const ['overwhelmed', 'intruded'],
            bodySignals: const ['heart', 'tense'],
          ),
      ],
      dayChecks: [
        for (var i = 1; i < 60; i++)
          if (i % 7 != 3)
            DayCheck(
              day: DateUtils.dateOnly(d(i)),
              mood: i % 5 == 0 ? DayMood.hard : DayMood.good,
            ),
      ],
      sleep: [
        for (var i = 1; i < 20; i++)
          SleepEntry(
            night: DateUtils.dateOnly(d(i)),
            bedTime: i.isEven ? 23 * 60 + 40 : 30,
            wakeTime: 7 * 60 + 15,
            latency: i % 3 == 0 ? 50 : 15,
            awakenings: i % 4,
            quality: 3 + i % 6,
          ),
      ],
      activities: [
        Activity(
          id: 'a',
          title: 'Marche',
          plannedFor: d(5),
          doneAt: d(5),
          pleasure: 6,
          mastery: 5,
        ),
        Activity(id: 'b', title: 'Appeler', plannedFor: d(4)),
      ],
    );
    pw.Font font(String f) => pw.Font.ttf(
      File('assets/fonts/$f').readAsBytesSync().buffer.asByteData(),
    );
    final bytes = await buildReport(
      summary: ReportSummary.compute(data, from: DateTime(2026, 9, 9), to: now),
      l10n: lookupAppLocalizations(const Locale('fr')),
      includeNotes: true,
      regular: font('Roboto-Regular.ttf'),
      bold: font('Roboto-Bold.ttf'),
    );
    expect(bytes.length, greaterThan(1000));
    final out = Platform.environment['REPORT_OUT'];
    if (out != null) File(out).writeAsBytesSync(bytes);
  });

  CrisisEntry crisis(String id, DateTime at, List<String> triggers) =>
      CrisisEntry(
        id: id,
        at: at,
        kind: CrisisKind.meltdown,
        triggers: triggers,
        sensoryLoad: 8,
        fatigue: 4,
        situation: '',
        warningSigns: '',
        helped: '',
        madeWorse: '',
      );

  test('the summary counts only the period, crisis days first', () {
    final summary = ReportSummary.compute(
      ReportData(
        results: [
          QuestionnaireResult(
            id: 'in',
            at: d(5),
            questionnaire: 'phq9',
            answers: const [0, 0, 0, 0, 0, 0, 0, 0, 1],
          ),
          QuestionnaireResult(
            id: 'old',
            at: d(200),
            questionnaire: 'phq9',
            answers: const [0, 0, 0, 0, 0, 0, 0, 0, 2],
          ),
          QuestionnaireResult(
            id: 'unknown',
            at: d(5),
            questionnaire: 'gone',
            answers: const [],
          ),
        ],
        crises: [
          crisis('a', d(3), const ['noise', 'crowd']),
          crisis('b', d(3, 18), const ['noise']),
          crisis('c', d(200), const ['light']),
        ],
        dayChecks: [
          DayCheck(day: DateUtils.dateOnly(d(3)), mood: DayMood.good),
          DayCheck(day: DateUtils.dateOnly(d(4)), mood: DayMood.hard),
          DayCheck(day: DateUtils.dateOnly(d(6)), mood: DayMood.good),
        ],
        sleep: const [],
        activities: [
          Activity(id: '1', title: 'Marche', plannedFor: d(2), doneAt: d(2)),
          Activity(id: '2', title: 'Appel', plannedFor: d(1)),
        ],
      ),
      from: d(90),
      to: now,
    );

    expect(summary.results.map((r) => r.id), ['in']);
    expect(summary.safetyFlags, [d(5)]);
    expect(summary.days, (crises: 2, crisisDays: 1, good: 1, hard: 1));
    expect(summary.months.values.single.crises, 2);
    expect(summary.meltdowns, 2);
    expect(summary.meanLoad, 8);
    expect(summary.topTriggers.first, isA<MapEntry<String, int>>());
    expect(summary.topTriggers.first.key, 'noise');
    expect(summary.topTriggers.first.value, 2);
    expect(summary.sleep, isNull);
    expect(summary.activitiesDone, 1);
    expect(summary.activitiesPlanned, 2);
  });
}
