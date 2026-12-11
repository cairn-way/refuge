import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/sleep/sleep_choices.dart';
import 'package:refuge/features/sleep/sleep_stats.dart';
import 'package:refuge/l10n/app_localizations.dart';

import '../../helpers.dart';

SleepEntry night(int day, {int quality = 6, int latency = 15}) => SleepEntry(
  night: DateTime(2026, 12, day),
  bedTime: 23 * 60 + 30,
  wakeTime: 7 * 60,
  latency: latency,
  awakenings: 1,
  quality: quality,
);

CrisisEntry crisis(int day) => CrisisEntry(
  id: '$day',
  at: DateTime(2026, 12, day, 16),
  kind: CrisisKind.meltdown,
  triggers: const [],
  sensoryLoad: 5,
  fatigue: 5,
  situation: '',
  warningSigns: '',
  helped: '',
  madeWorse: '',
);

void main() {
  test('time in bed crosses midnight', () {
    final n = night(3, latency: 30);
    expect(n.minutesInBed, 7 * 60 + 30);
    expect(n.minutesAsleep, 7 * 60);
  });

  test('summary covers the last two weeks', () {
    final s = summarizeRecent([
      night(1, quality: 2),
      night(8, quality: 4, latency: 50),
      night(9, quality: 8),
    ], DateTime(2026, 12, 20));
    expect(s!.nights, 2);
    expect(s.quality, 6);
    expect(s.slowNights, 1);
  });

  test('nights before crisis days are compared with the others', () {
    final link = crisisSleepLink(
      [
        night(1, quality: 2),
        night(2, quality: 3),
        night(3, quality: 4),
        night(4, quality: 8),
        night(5, quality: 7),
        night(6, quality: 9),
      ],
      [crisis(1), crisis(2), crisis(3)],
    );
    expect(link!.before, 3);
    expect(link.other, 8);
    expect(crisisSleepLink([night(1)], [crisis(1)]), isNull);
  });

  testWidgets('a night is logged from the journal', (tester) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Journal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Noter ma nuit'));
    await tester.pumpAndSettle();
    expect(find.text('8 h 00 au lit'), findsOneWidget);
    await tester.tap(find.text('10 à 20 min'));
    await tester.tap(find.text('3 ou plus'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Slider));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    expect(await storedJson(db, 'sleep_entries'), contains('"awakenings":3'));
    expect(find.text('Cette nuit'), findsOneWidget);
  });

  test('a night counts as slow from the 20 to 40 minute bucket', () {
    final s = summarizeNights([
      night(1, latency: 15),
      night(2, latency: slowLatency),
    ])!;
    expect(s.slowNights, 1);
    expect(s.wokenNights, 0);
  });

  test('a bedtime after midnight averages as late, not early', () {
    final s = summarizeNights([
      SleepEntry(
        night: DateTime(2026, 12, 1),
        bedTime: 23 * 60 + 30,
        wakeTime: 7 * 60,
        latency: 5,
        awakenings: 0,
        quality: 5,
      ),
      SleepEntry(
        night: DateTime(2026, 12, 2),
        bedTime: 30,
        wakeTime: 7 * 60,
        latency: 5,
        awakenings: frequentAwakenings,
        quality: 5,
      ),
    ])!;
    expect(s.bedTime, 0);
    expect(s.wokenNights, 1);
  });

  test('every latency choice has its own label', () {
    final l10n = lookupAppLocalizations(const Locale('fr'));
    final labels = {for (final m in latencyChoices) latencyLabel(l10n, m)};
    expect(labels, hasLength(latencyChoices.length));
    expect(awakeningLabel(l10n, awakeningChoices.last), l10n.threeOrMore);
  });
}
