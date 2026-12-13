import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';

import '../../helpers.dart';

final today = DateUtils.dateOnly(DateTime.now());
final save = find.widgetWithText(FilledButton, 'Enregistrer');

Future<void> openTab(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(testApp(db));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Activités'));
  await tester.pumpAndSettle();
}

Future<Map<String, Object?>> onlyActivity(AppDatabase db) async {
  final stored = jsonDecode(await storedJson(db, 'activities')) as List;
  return (stored.single as Map).cast();
}

void main() {
  testWidgets('an activity is planned once it has a title', (tester) async {
    final db = testDatabase();
    await openTab(tester, db);
    expect(find.textContaining('Rien de prévu'), findsOneWidget);

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Planifier'));
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(save).onPressed, isNull);

    await tester.enterText(find.byType(TextField), '  Marcher dix minutes ');
    await tester.pump();
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(find.text('Marcher dix minutes'), findsOneWidget);
    final stored = await onlyActivity(db);
    expect(stored['title'], 'Marcher dix minutes');
    expect(stored['plannedFor'], today.toIso8601String());
    expect(stored['doneAt'], isNull);
  });

  testWidgets('a planned activity is renamed in place', (tester) async {
    final db = testDatabase();
    final day = today.add(const Duration(days: 2));
    await activities.save(
      db,
      Activity(id: 'a1', title: 'Marcher', plannedFor: day),
    );
    await openTab(tester, db);

    await tester.tap(find.text('Marcher'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AlertDialog, 'Modifier'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Marcher'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Marcher au parc');
    await tester.pump();
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(find.text('Marcher au parc'), findsOneWidget);
    final stored = await onlyActivity(db);
    expect(stored['id'], 'a1');
    expect(stored['title'], 'Marcher au parc');
    expect(stored['plannedFor'], day.toIso8601String());
  });

  testWidgets('a planned activity is moved to another day', (tester) async {
    final db = testDatabase();
    final tenth = DateTime(today.year, today.month + 1, 10);
    await activities.save(
      db,
      Activity(id: 'a1', title: 'Marcher', plannedFor: tenth),
    );
    await openTab(tester, db);

    await tester.tap(find.text('Marcher'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.calendar_today_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('11'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();

    final stored = await onlyActivity(db);
    expect(
      stored['plannedFor'],
      DateTime(today.year, today.month + 1, 11).toIso8601String(),
    );
  });

  testWidgets('an activity planned long ago still opens its calendar', (
    tester,
  ) async {
    final db = testDatabase();
    await activities.save(
      db,
      Activity(
        id: 'a1',
        title: 'Marcher',
        plannedFor: today.subtract(const Duration(days: 90)),
      ),
    );
    await openTab(tester, db);

    await tester.tap(find.text('Marcher'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.calendar_today_outlined));
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsOneWidget);
  });

  testWidgets('marking an activity done records how it went', (tester) async {
    final db = testDatabase();
    await activities.save(
      db,
      Activity(id: 'a1', title: 'Marcher', plannedFor: today),
    );
    await openTab(tester, db);

    await tester.tap(find.byTooltip("C'est fait"));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Slider).first);
    await tester.pump();
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(find.text('Faites'), findsOneWidget);
    final stored = await onlyActivity(db);
    expect(stored['doneAt'], isNotNull);
    expect(stored['pleasure'], 5);
    expect(stored['mastery'], isNull);
  });

  testWidgets('the ratings of a done activity are corrected, not its date', (
    tester,
  ) async {
    final db = testDatabase();
    final doneAt = DateTime(2026, 12, 1, 18);
    await activities.save(
      db,
      Activity(
        id: 'a1',
        title: 'Marcher',
        plannedFor: DateTime(2026, 12, 1),
        doneAt: doneAt,
        pleasure: 2,
        mastery: 3,
      ),
    );
    await openTab(tester, db);

    await tester.tap(find.text('Marcher'));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.byType(Slider).last);
    await tester.pump();
    await tester.tap(save);
    await tester.pumpAndSettle();

    final stored = await onlyActivity(db);
    expect(stored['doneAt'], doneAt.toIso8601String());
    expect(stored['pleasure'], 2);
    expect(stored['mastery'], 5);
  });

  testWidgets('swiping an activity away asks before deleting it', (
    tester,
  ) async {
    final db = testDatabase();
    await activities.save(
      db,
      Activity(id: 'a1', title: 'Marcher', plannedFor: today),
    );
    await openTab(tester, db);

    await tester.drag(find.text('Marcher'), const Offset(-700, 0));
    await tester.pumpAndSettle();
    expect(find.text('Supprimer « Marcher » ?'), findsOneWidget);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.text('Marcher'), findsOneWidget);

    await tester.drag(find.text('Marcher'), const Offset(-700, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();

    expect(find.text('Marcher'), findsNothing);
    expect(await storedJson(db, 'activities'), '[]');
  });
}
