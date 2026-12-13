import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/models.dart';

import '../../helpers.dart';

void main() {
  testWidgets('the score chart reads out its latest scores', (tester) async {
    final semantics = tester.ensureSemantics();
    final db = testDatabase();
    for (var i = 0; i < 10; i++) {
      await questionnaireResults.save(
        db,
        QuestionnaireResult(
          id: '$i',
          at: DateTime(2026, 1, 1 + 14 * i),
          questionnaire: 'phq9',
          answers: List.filled(9, i % 4),
        ),
      );
    }
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mesurer'));
    await tester.pumpAndSettle();

    expect(
      find.bySemanticsLabel(
        RegExp(r'du plus ancien au plus récent : 18, 27, 0, 9, 18, 27, 0, 9$'),
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
