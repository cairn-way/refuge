import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/services/screen_awake.dart';

import '../../helpers.dart';

Future<void> openJournal(WidgetTester tester, AppDatabase db) async {
  useTallView(tester);
  await tester.pumpWidget(testApp(db));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Journal'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a place described in the journal is saved', (tester) async {
    final db = testDatabase();
    await openJournal(tester, db);
    expect(find.text('Y aller'), findsNothing);

    await tester.tap(find.text('Le décrire'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Son nom'),
      'la cabane',
    );
    await tester.enterText(
      find.widgetWithText(TextField, "Ce que j'entends"),
      'La pluie sur le toit',
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    final place = await imaginedPlace.read(db);
    expect(place.name, 'la cabane');
    expect(place.sound, 'La pluie sur le toit');
    expect(find.text('Y aller'), findsOneWidget);
  });

  testWidgets('going there shows one filled sense at a time', (tester) async {
    final db = testDatabase();
    await imaginedPlace.write(
      db,
      const ImaginedPlace(
        name: 'la cabane',
        sound: 'La pluie sur le toit',
        touch: 'Un plaid chaud',
      ),
    );
    await openJournal(tester, db);

    await tester.tap(find.text('Y aller'));
    await tester.pumpAndSettle();
    expect(find.textContaining('la cabane'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Ce que vous entendez'), findsOneWidget);
    expect(find.text('La pluie sur le toit'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Un plaid chaud'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.textContaining('ouvrez les yeux'), findsOneWidget);

    await tester.tap(find.text('Terminer'));
    await tester.pumpAndSettle();
    expect(find.text('Y aller'), findsOneWidget);
  });

  Future<void> openPlan(WidgetTester tester, AppDatabase db) async {
    await tester.pumpWidget(
      testRoute(
        db,
        const CrisisPlanView(plan: CrisisPlan(whatHelps: 'Casque')),
        overrides: [screenAwakeProvider.overrideWithValue(FakeScreen())],
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('the crisis plan has no way to an empty place', (tester) async {
    await openPlan(tester, testDatabase());
    expect(find.text('Aller dans mon lieu sûr'), findsNothing);
  });

  testWidgets('the crisis plan leads to a described place', (tester) async {
    final db = testDatabase();
    await imaginedPlace.write(db, const ImaginedPlace(sight: 'Une forêt'));
    await openPlan(tester, db);

    await tester.tap(find.text('Aller dans mon lieu sûr'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Une forêt'), findsOneWidget);
  });
}
