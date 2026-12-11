import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:refuge/content/crisis.dart';
import 'package:refuge/content/emotions.dart';
import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/features/report/report_summary.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/colors.dart';
import 'package:refuge/ui/format.dart';

String _clock(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
    '${(minutes % 60).toString().padLeft(2, '0')}';

Future<Uint8List> buildReport({
  required ReportSummary summary,
  required AppLocalizations l10n,
  required bool includeNotes,
  required pw.Font regular,
  required pw.Font bold,
}) async {
  final lang = l10n.localeName;
  final date = DateFormat.yMMMd(lang);
  final month = DateFormat.yMMMM(lang);
  final decimal = NumberFormat('0.0', lang);
  final sep = lang == 'fr' ? ' : ' : ': ';
  final ReportSummary(:results, :crises, :days) = summary;

  final theme = pw.ThemeData.withFont(base: regular, bold: bold).copyWith(
    defaultTextStyle: pw.TextStyle(font: regular, fontBold: bold, fontSize: 10),
  );
  final accent = PdfColor.fromInt(AppColors.print.toARGB32());
  pw.Widget h1(String t) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 18, bottom: 6),
    child: pw.Text(
      t,
      style: pw.TextStyle(
        fontSize: 15,
        fontWeight: pw.FontWeight.bold,
        color: accent,
      ),
    ),
  );
  pw.Widget h2(String t) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 8, bottom: 4),
    child: pw.Text(t, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
  );
  pw.Widget p(String t) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 3),
    child: pw.Text(t),
  );
  pw.Widget table(
    List<String> headers,
    List<List<String>> rows, [
    Map<int, pw.TableColumnWidth>? widths,
  ]) => pw.TableHelper.fromTextArray(
    headers: headers,
    columnWidths: widths,
    data: rows,
    headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
    cellStyle: const pw.TextStyle(fontSize: 9),
    headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
    cellAlignment: pw.Alignment.centerLeft,
    border: const pw.TableBorder(
      horizontalInside: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
      bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
    ),
  );

  final body = <pw.Widget>[];

  body.add(h1(l10n.reportQuestionnaires));
  if (results.isEmpty) {
    body.add(p(l10n.reportNothing));
  } else {
    body.add(
      table(
        [
          l10n.reportDate,
          l10n.reportQuestionnaire,
          l10n.reportScore,
          l10n.reportLevel,
        ],
        [
          for (final r in results)
            if (questionnaireById(r.questionnaire) case final q?)
              [
                date.format(r.at),
                q.name,
                q.scoreText(q.scoreOf(r.answers)),
                q.band(q.scoreOf(r.answers))?.label.pick(lang) ??
                    (q.aboveThreshold(q.scoreOf(r.answers))
                        ? l10n.reportAboveThreshold
                        : l10n.reportBelowThreshold),
              ],
        ],
      ),
    );
    if (summary.safetyFlags.isNotEmpty) {
      body.add(pw.SizedBox(height: 6));
      body.add(
        pw.Text(
          l10n.reportPhq9Item9(summary.safetyFlags.map(date.format).join(', ')),
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.red800,
          ),
        ),
      );
    }
  }

  body.add(h1(l10n.reportCrisesAndDays));
  body.add(
    p(
      l10n.reportCrisisCounts(
        days.crises,
        summary.meltdowns,
        summary.shutdowns,
        days.crisisDays,
        days.good,
        days.hard,
      ),
    ),
  );
  if (summary.months.isNotEmpty) {
    body.add(
      table(
        [l10n.reportMonth, l10n.legendCrisis, l10n.legendGood, l10n.legendHard],
        [
          for (final MapEntry(key: m, value: t) in summary.months.entries)
            [month.format(m), '${t.crises}', '${t.good}', '${t.hard}'],
        ],
      ),
    );
  }
  if (crises.isNotEmpty) {
    body.add(pw.SizedBox(height: 6));
    body.add(
      p(
        l10n.averageLoad(
          decimal.format(summary.meanLoad!),
          decimal.format(summary.meanFatigue!),
        ),
      ),
    );
    final triggers = summary.topTriggers;
    if (triggers.isNotEmpty) {
      body.add(h2(l10n.reportTopTriggers));
      body.add(
        p(
          triggers
              .map(
                (t) =>
                    '${crisisTriggers[t.key]?.pick(lang) ?? t.key} (${t.value})',
              )
              .join(', '),
        ),
      );
    }
    final feelings = summary.topFeelings;
    if (feelings.isNotEmpty) {
      body.add(h2(l10n.reportTopFeelings));
      body.add(
        p(
          feelings
              .map((f) => '${emotionLabelIn(lang, f.key)} (${f.value})')
              .join(', '),
        ),
      );
    }
    body.add(h2(l10n.reportCrisisList));
    body.add(
      table(
        [
          l10n.reportDate,
          l10n.reportKind,
          l10n.reportTriggers,
          l10n.reportLoadFatigue,
          l10n.reportFeelings,
        ],
        [
          for (final c in crises)
            [
              DateFormat.yMd(lang).add_Hm().format(c.at),
              crisisKinds[c.kind]!.pick(lang),
              c.triggers
                  .map((t) => crisisTriggers[t]?.pick(lang) ?? t)
                  .join(', '),
              '${c.sensoryLoad ?? '-'} / ${c.fatigue ?? '-'}',
              [
                ...c.emotions,
                ...c.bodySignals,
              ].map((e) => emotionLabelIn(lang, e)).join(', '),
            ],
        ],
        const {
          0: pw.FixedColumnWidth(62),
          1: pw.FixedColumnWidth(62),
          2: pw.FlexColumnWidth(3),
          3: pw.FixedColumnWidth(62),
          4: pw.FlexColumnWidth(3),
        },
      ),
    );
    if (includeNotes) {
      body.add(h2(l10n.reportCrisisNotes));
      for (final c in crises) {
        final notes = [
          if (c.situation.isNotEmpty) '${l10n.situation}$sep${c.situation}',
          if (c.warningSigns.isNotEmpty)
            '${l10n.warningSigns}$sep${c.warningSigns}',
          if (c.helped.isNotEmpty) '${l10n.crisisHelped}$sep${c.helped}',
          if (c.madeWorse.isNotEmpty) '${l10n.madeWorse}$sep${c.madeWorse}',
        ];
        if (notes.isEmpty) continue;
        body.add(
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 4, bottom: 4),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  DateFormat.yMMMd(lang).add_Hm().format(c.at),
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 9,
                  ),
                ),
                for (final n in notes)
                  pw.Text(n, style: const pw.TextStyle(fontSize: 9)),
              ],
            ),
          ),
        );
      }
    }
  }

  body.add(h1(l10n.sleep));
  if (summary.sleep case final sleep?) {
    body.add(
      p(
        l10n.reportSleepSummary(
          sleep.nights,
          _clock(sleep.bedTime),
          _clock(sleep.wakeTime),
          formatDuration(sleep.inBed),
          formatDuration(sleep.asleep),
          decimal.format(sleep.quality),
        ),
      ),
    );
    body.add(
      p(l10n.reportSleepDifficulties(sleep.slowNights, sleep.wokenNights)),
    );
    if (summary.sleepLink case final link?) {
      body.add(
        p(
          l10n.sleepBeforeCrisis(
            decimal.format(link.before),
            link.beforeCount,
            decimal.format(link.other),
            link.otherCount,
          ),
        ),
      );
    }
  } else {
    body.add(p(l10n.reportNothing));
  }

  body.add(h1(l10n.navActivities));
  body.add(
    p(
      summary.activitiesPlanned == 0
          ? l10n.reportNothing
          : l10n.reportActivities(
              summary.activitiesDone,
              summary.activitiesPlanned,
            ),
    ),
  );

  body.add(pw.SizedBox(height: 16));
  body.add(
    pw.Text(
      l10n.reportFooter,
      style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
    ),
  );

  final doc = pw.Document(title: l10n.reportTitle, author: l10n.appTitle);
  doc.addPage(
    pw.MultiPage(
      theme: theme,
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      header: (context) => context.pageNumber == 1
          ? pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  l10n.reportTitle,
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                    color: accent,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  l10n.reportPeriod(
                    date.format(summary.from),
                    date.format(summary.to),
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  l10n.reportDisclaimer,
                  style: const pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            )
          : pw.SizedBox(),
      footer: (context) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
          '${context.pageNumber} / ${context.pagesCount}',
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
        ),
      ),
      build: (_) => body,
    ),
  );
  return doc.save();
}
