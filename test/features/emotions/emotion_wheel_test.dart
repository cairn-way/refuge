import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/emotions.dart';

import '../../helpers.dart';

void main() {
  test('every emotion id is unique', () {
    final ids = [
      for (final c in coreEmotions) ...[c.id, ...c.nuances.keys],
      ...bodySignals.keys,
    ];
    expect(ids.toSet().length, ids.length);
  });

  testWidgets('the wheel fills the emotion of a thought record', (
    tester,
  ) async {
    useTallView(tester);
    await tester.pumpWidget(testApp(testDatabase()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pensées'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nouvelle fiche'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Trouver le mot avec la roue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Peur').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Débordé(e)').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Toutes les émotions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Colère').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Envahi(e)').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ventre noué'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Terminé'));
    await tester.pumpAndSettle();

    final field = tester.widget<EditableText>(
      find.descendant(
        of: find.widgetWithText(
          TextField,
          'Débordé(e), Envahi(e), Ventre noué',
        ),
        matching: find.byType(EditableText),
      ),
    );
    expect(field.controller.text, 'Débordé(e), Envahi(e), Ventre noué');
  });

  test('a selection lists emotions before body signals', () {
    const selection = EmotionSelection(
      emotions: ['fear', 'overwhelmed'],
      signals: ['stomach'],
    );
    expect(selection.labels('fr'), ['Peur', 'Débordé(e)', 'Ventre noué']);
    expect(selection.labels('en'), ['Fear', 'Overwhelmed', 'Knotted stomach']);
  });
}
