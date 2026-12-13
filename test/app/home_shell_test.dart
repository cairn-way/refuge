import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/home_shell.dart';

import '../helpers.dart';

final notice = find.textContaining('sans chiffrement');

void main() {
  testWidgets('the web version opens on a notice that it is only a trial', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(testDatabase(), home: const HomeShell(trial: true)),
    );
    await tester.pumpAndSettle();
    expect(notice, findsOneWidget);
    expect(find.text("Installer l'application"), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Fermer'));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
  });

  testWidgets('an installed app shows no trial notice', (tester) async {
    await tester.pumpWidget(testApp(testDatabase()));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
  });
}
