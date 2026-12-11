import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/crisis/crisis_calendar.dart';
import 'package:refuge/features/crisis/day_status.dart';
import 'package:refuge/ui/ui.dart';

import '../../helpers.dart';

void main() {
  test('a crisis wins over a calm mark on the same day', () {
    final day = DateTime(2026, 12, 3);
    final statuses = dayStatuses(
      [
        CrisisEntry(
          id: '1',
          at: DateTime(2026, 12, 3, 15),
          kind: CrisisKind.meltdown,
          triggers: const [],
          sensoryLoad: 8,
          fatigue: 7,
          situation: '',
          warningSigns: '',
          helped: '',
          madeWorse: '',
        ),
      ],
      [
        DayCheck(day: day, mood: DayMood.good),
        DayCheck(day: DateTime(2026, 12, 4), mood: DayMood.hard),
      ],
    );
    const scheme = ColorScheme.light();
    expect(statuses[dayKey(day)]!.color(scheme), scheme.error);
    expect(statuses['2026-12-04']!.color(scheme), AppColors.hardDay);
  });

  testWidgets('today can be marked as a day without crisis', (tester) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Journal').first);
    await tester.pumpAndSettle();

    expect(find.text('Et aujourd\'hui ?'), findsOneWidget);
    expect(find.text('Ça allait (0)'), findsOneWidget);
    await tester.tap(find.text('Ça va'));
    await tester.pumpAndSettle();

    expect(find.text('Et aujourd\'hui ?'), findsNothing);
    expect(find.text('Ça allait (1)'), findsOneWidget);
    expect(await storedJson(db, 'day_checks'), contains('"mood":"good"'));

    await tester.tap(find.text('${DateTime.now().day}').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Effacer ce jour'));
    await tester.pumpAndSettle();
    expect(find.text('Et aujourd\'hui ?'), findsOneWidget);
  });

  test('the month grid starts on the right weekday', () {
    // December 2026 starts on a Tuesday.
    final december = DateTime(2026, 12);
    expect(leadingBlankDays(december, 1), 1);
    expect(leadingBlankDays(december, 0), 2);
    // February 2026 starts on a Sunday.
    expect(leadingBlankDays(DateTime(2026, 2), 1), 6);
    expect(leadingBlankDays(DateTime(2026, 2), 0), 0);
  });

  test('days are tallied per month without counting crisis days as calm', () {
    final statuses = dayStatuses(
      [
        CrisisEntry(
          id: '1',
          at: DateTime(2026, 11, 30, 9),
          kind: CrisisKind.shutdown,
          triggers: const [],
          sensoryLoad: 5,
          fatigue: 5,
          situation: '',
          warningSigns: '',
          helped: '',
          madeWorse: '',
        ),
      ],
      [
        DayCheck(day: DateTime(2026, 11, 30), mood: DayMood.good),
        DayCheck(day: DateTime(2026, 12, 1), mood: DayMood.good),
        DayCheck(day: DateTime(2026, 12, 2), mood: DayMood.hard),
      ],
    );
    final months = tallyByMonth(statuses.values);
    expect(months.keys, [DateTime(2026, 11), DateTime(2026, 12)]);
    expect(months[DateTime(2026, 11)], (
      crises: 1,
      crisisDays: 1,
      good: 0,
      hard: 0,
    ));
    expect(months[DateTime(2026, 12)], (
      crises: 0,
      crisisDays: 0,
      good: 1,
      hard: 1,
    ));
  });
}
