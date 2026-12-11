import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/models.dart';

import '../../helpers.dart';

void main() {
  Future<void> openThoughts(WidgetTester tester) async {
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pensées'));
    await tester.pumpAndSettle();
  }

  testWidgets('a ladder is built easiest first and an attempt is logged', (
    tester,
  ) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await openThoughts(tester);

    await tester.tap(find.text('Nouvelle échelle'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Ce que je crains ou évite'),
      'Téléphoner',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Étape 1'),
      'Appeler le médecin',
    );
    await tester.tap(find.text('Ajouter une étape'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Étape 2'),
      'Appeler un ami',
    );
    final sliders = find.byType(Slider);
    await tester.tapAt(
      tester.getRect(sliders.at(0)).centerRight - const Offset(30, 0),
    );
    await tester.tapAt(
      tester.getRect(sliders.at(1)).centerLeft + const Offset(80, 0),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    final ladder = (await exposureLadders.all(db)).single;
    expect(ladder.steps.map((s) => s.text), [
      'Appeler un ami',
      'Appeler le médecin',
    ]);

    await tester.tap(find.text('Téléphoner'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Appeler un ami'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Noter un essai'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, "Ce qui s'est passé"),
      "Il a répondu, c'était court",
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    final attempt = (await exposureAttempts.all(db)).single;
    expect(attempt.step, ladder.steps.first.id);
    expect(find.textContaining('Il a répondu'), findsOneWidget);
  });

  testWidgets('deleting a ladder deletes its attempts', (tester) async {
    useTallView(tester);
    final db = testDatabase();
    final at = DateTime(2026, 12, 1);
    await exposureLadders.save(
      db,
      ExposureLadder(
        id: 'l',
        at: at,
        fear: 'Téléphoner',
        steps: const [ExposureStep(id: 's', text: 'Appeler un ami')],
      ),
    );
    await exposureAttempts.save(
      db,
      ExposureAttempt(id: 'a', ladder: 'l', step: 's', at: at),
    );
    await tester.pumpWidget(testApp(db));
    await openThoughts(tester);

    await tester.tap(find.text('Téléphoner'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Modifier'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer').last);
    await tester.pumpAndSettle();

    expect(await exposureLadders.all(db), isEmpty);
    expect(await exposureAttempts.all(db), isEmpty);
  });
}
