import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/problems/problem_options.dart';

import '../../helpers.dart';

void main() {
  testWidgets('a problem goes from options to a chosen plan', (tester) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pensées'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Commencer'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Le problème'),
      'Dossier CAF bloqué',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Solution 1'),
      'Appeler',
    );
    await tester.tap(find.text('Ajouter une solution'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Solution 2'),
      'Écrire un mail',
    );
    await tester.pumpAndSettle();
    expect(find.text('Le plan'), findsNothing);
    await tester.tap(find.widgetWithText(RadioListTile<int>, 'Écrire un mail'));
    await tester.pumpAndSettle();
    expect(find.text('4. Le plan'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Ce que vous allez faire'),
      'Mardi 10 h',
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(await storedJson(db, 'problem_records'), contains('"chosen":1'));
    expect(find.text('Dossier CAF bloqué'), findsOneWidget);
  });

  group('compactOptions', () {
    const a = ProblemOption(text: 'Appeler');
    const empty = ProblemOption();
    const b = ProblemOption(text: 'Écrire');

    test('drops empty options and follows the chosen one', () {
      final r = compactOptions([a, empty, b], 2);
      expect(r.options.map((o) => o.text), ['Appeler', 'Écrire']);
      expect(r.chosen, 1);
    });

    test('keeps the right option when two share a text', () {
      final r = compactOptions([a, empty, a], 2);
      expect(r.options, hasLength(2));
      expect(r.chosen, 1);
    });

    test('forgets a choice that pointed to an empty option', () {
      expect(compactOptions([a, empty], 1).chosen, isNull);
      expect(compactOptions([a], null).chosen, isNull);
    });
  });
}
