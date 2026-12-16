import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/models.dart';

import '../helpers.dart';

void main() {
  const intro = 'Trois exercices pour faire baisser le stress';

  testWidgets('the intro shows in full before the first use', (tester) async {
    await tester.pumpWidget(testApp(testDatabase()));
    await tester.pumpAndSettle();

    expect(find.textContaining(intro), findsOneWidget);
    expect(find.text('Comment ça marche'), findsNothing);
  });

  testWidgets('the intro waits behind a button once used', (tester) async {
    final db = testDatabase();
    await breathingSessions.save(
      db,
      BreathingSession(
        id: '1',
        at: DateTime(2026, 12, 1),
        protocol: 'resonance',
        seconds: 300,
      ),
    );
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();

    expect(find.textContaining(intro), findsNothing);
    await tester.tap(find.text('Comment ça marche'));
    await tester.pumpAndSettle();
    expect(find.textContaining(intro), findsOneWidget);
  });

  testWidgets('a section note opens from the icon beside its title', (
    tester,
  ) async {
    const note = 'Des sons de nature pour se poser';
    await tester.pumpWidget(testApp(testDatabase()));
    await tester.pumpAndSettle();

    expect(find.textContaining(note), findsNothing);
    await tester.scrollUntilVisible(find.byTooltip('En savoir plus'), 200);
    await tester.tap(find.byTooltip('En savoir plus'));
    await tester.pumpAndSettle();
    expect(find.textContaining(note), findsOneWidget);
  });
}
