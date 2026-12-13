import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('the tabs and the help button are reachable', (tester) async {
    await tester.pumpWidget(testApp(testDatabase()));
    await tester.pumpAndSettle();

    expect(find.text('Soupir cyclique'), findsOneWidget);
    await tester.tap(find.text('Mesurer'));
    await tester.pumpAndSettle();
    expect(find.text('PHQ-9'), findsOneWidget);
    await tester.tap(find.text('Activités'));
    await tester.pumpAndSettle();
    expect(find.text('Planifier'), findsOneWidget);
    await tester.tap(find.text('Pensées'));
    await tester.pumpAndSettle();
    expect(find.text('Nouvelle fiche'), findsOneWidget);

    await tester.tap(find.text('Aide'));
    await tester.pumpAndSettle();
    expect(find.text('Appeler le 3114'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('À propos'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'À propos'), findsOneWidget);
  });

  testWidgets('a PHQ-9 with a positive item 9 shows the crisis card', (
    tester,
  ) async {
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mesurer'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Remplir').first);
    await tester.pumpAndSettle();

    final button = find.widgetWithText(FilledButton, 'Voir le résultat');
    final scrollable = find.byType(Scrollable).last;
    final unanswered = find.byWidgetPredicate(
      (w) =>
          w is ChoiceChip &&
          !w.selected &&
          (w.label as Text).data == 'Plusieurs jours',
    );
    for (var i = 0; i < 9; i++) {
      await tester.scrollUntilVisible(
        unanswered.first,
        200,
        scrollable: scrollable,
      );
      await tester.tap(unanswered.first);
      await tester.pump();
    }
    await tester.scrollUntilVisible(button, 200, scrollable: scrollable);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('9/27'), findsOneWidget);
    expect(find.text('Niveau léger'), findsOneWidget);
    expect(find.textContaining('3114 répond 24 h/24'), findsOneWidget);
    expect(await storedJson(db, 'questionnaire_results'), contains('phq9'));
  });

  testWidgets('a breathing session starts without a stress rating', (
    tester,
  ) async {
    useTallView(tester);
    await tester.pumpWidget(
      testApp(testDatabase(), locale: const Locale('en')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Start').first);
    await tester.pumpAndSettle();

    final start = find.widgetWithText(FilledButton, 'Start');
    expect(tester.widget<FilledButton>(start).onPressed, isNotNull);

    await tester.tap(start);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Breathe in'), findsOneWidget);
    final screenCenter =
        tester.view.physicalSize.width / tester.view.devicePixelRatio / 2;
    expect(
      tester.getCenter(find.text('Breathe in')).dx,
      moreOrLessEquals(screenCenter),
    );
    expect(
      tester
          .getCenter(
            find.byWidgetPredicate(
              (w) =>
                  w is Container &&
                  (w.decoration as BoxDecoration?)?.shape == BoxShape.circle,
            ),
          )
          .dx,
      moreOrLessEquals(screenCenter),
    );
    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Session finished'), findsOneWidget);
  });

  testWidgets('the breathing guide switches to a wave and remembers it', (
    tester,
  ) async {
    useTallView(tester);
    final db = testDatabase();
    final circle = find.byWidgetPredicate(
      (w) =>
          w is Container &&
          (w.decoration as BoxDecoration?)?.shape == BoxShape.circle,
    );
    await tester.pumpWidget(testApp(db, locale: const Locale('en')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Start').first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Start'));
    await tester.pump(const Duration(seconds: 1));
    expect(circle, findsOneWidget);

    await tester.tap(find.text('Wave'));
    await tester.pump(const Duration(seconds: 1));
    expect(circle, findsNothing);
    expect(find.text('Breathe in'), findsOneWidget);
    expect(
      await db.setting('breathing_preferences'),
      '{"view":"wave","vibrate":true,"voice":false}',
    );

    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
  });

  testWidgets('progressive relaxation alternates tensing and releasing', (
    tester,
  ) async {
    useTallView(tester);
    await tester.pumpWidget(
      testApp(testDatabase(), locale: const Locale('en')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Start').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Start'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Tense'), findsOneWidget);
    expect(find.text('Hands and forearms'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
    expect(find.text('Release'), findsOneWidget);
    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Session finished'), findsOneWidget);
  });

  testWidgets('the crisis plan is written once and opens from the shield', (
    tester,
  ) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Plan de crise'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField).first,
      'Casque antibruit\nNe pas parler',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Message à montrer'),
      'Je suis en surcharge',
    );
    await tester.scrollUntilVisible(
      find.text('Enregistrer'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    expect(await storedJson(db, 'crisis_plan'), contains('Casque antibruit'));

    await tester.tap(find.byTooltip('Plan de crise'));
    await tester.pumpAndSettle();
    expect(find.text('Casque antibruit\nNe pas parler'), findsOneWidget);
    await tester.tap(find.text('Montrer mon message'));
    await tester.pumpAndSettle();
    expect(find.text('Je suis en surcharge'), findsOneWidget);
  });

  testWidgets('a crisis is logged with its triggers', (tester) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Journal').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Noter une crise'));
    await tester.pumpAndSettle();

    final save = find.text('Enregistrer');
    final scrollable = find.byType(Scrollable).last;
    await tester.tap(find.widgetWithText(ChoiceChip, 'Shutdown'));
    await tester.tap(find.widgetWithText(FilterChip, 'Bruit'));
    await tester.pump();
    for (final slider in [0, 1]) {
      await tester.scrollUntilVisible(
        find.byType(Slider).at(slider),
        200,
        scrollable: scrollable,
      );
      await tester.tap(find.byType(Slider).at(slider));
      await tester.pump();
    }
    await tester.scrollUntilVisible(save, 200, scrollable: scrollable);
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(
      await storedJson(db, 'crisis_entries'),
      contains('"kind":"shutdown"'),
    );
    expect(await storedJson(db, 'crisis_entries'), contains('noise'));
    expect(find.text('Shutdown'), findsOneWidget);
  });
}
