import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/services/screen_awake.dart';

import '../../helpers.dart';

const plan = CrisisPlan(
  whatHelps: 'Casque et capuche',
  messageForOthers: "Je ne peux pas parler pour l'instant.",
);

Future<FakeScreen> openPlan(WidgetTester tester) async {
  final screen = FakeScreen();
  await tester.pumpWidget(
    testRoute(
      testDatabase(),
      const CrisisPlanView(plan: plan),
      overrides: [screenAwakeProvider.overrideWithValue(screen)],
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return screen;
}

void main() {
  testWidgets('the screen stays on while the plan or its message is shown', (
    tester,
  ) async {
    final screen = await openPlan(tester);
    expect(screen.kept, [true]);

    await tester.tap(find.text('Montrer mon message'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(plan.messageForOthers));
    await tester.pumpAndSettle();
    expect(find.text(plan.messageForOthers), findsNothing);
    expect(screen.kept, [true]);

    await tester.tap(find.byTooltip('Fermer'));
    await tester.pumpAndSettle();
    expect(screen.kept, [true, false]);
  });

  testWidgets('a plan left untouched for ten minutes lets the screen go', (
    tester,
  ) async {
    final screen = await openPlan(tester);

    await tester.pump(const Duration(minutes: 9));
    await tester.tap(find.text(plan.whatHelps));
    await tester.pump(const Duration(minutes: 9));
    expect(screen.kept, [true]);

    await tester.pump(const Duration(minutes: 1));
    expect(screen.kept, [true, false]);

    await tester.tap(find.text(plan.whatHelps));
    await tester.pump();
    expect(screen.kept, [true, false, true]);
  });
}
