import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/features/compassion/compassion_edit_page.dart';
import 'package:refuge/features/crisis/crisis_entry_edit_page.dart';
import 'package:refuge/features/crisis/crisis_plan_edit_page.dart';
import 'package:refuge/features/crisis/imagined_place_edit_page.dart';
import 'package:refuge/features/exposure/attempt_edit_page.dart';
import 'package:refuge/features/exposure/ladder_edit_page.dart';
import 'package:refuge/features/problems/problem_edit_page.dart';
import 'package:refuge/features/self_messages/self_message_edit_page.dart';
import 'package:refuge/features/thoughts/thought_record_edit_page.dart';
import 'package:refuge/ui/ui.dart';

import 'helpers.dart';

final question = find.textContaining('Quitter sans enregistrer');
final editor = find.byType(EditorScaffold);

Future<void> open(WidgetTester tester, Widget page) async {
  useTallView(tester);
  await tester.pumpWidget(testRoute(testDatabase(), page));
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Future<void> goBack(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

void main() {
  final editors = <String, Widget>{
    'thought record': const ThoughtRecordEditPage(),
    'crisis plan': const CrisisPlanEditPage(plan: CrisisPlan()),
    'crisis entry': const CrisisEntryEditPage(),
    'imagined place': const ImaginedPlaceEditPage(place: ImaginedPlace()),
    'problem': const ProblemEditPage(),
    'exposure ladder': const LadderEditPage(),
    'exposure attempt': const AttemptEditPage(ladderId: 'l', stepId: 's'),
    'self-compassion': const CompassionEditPage(),
    'message to oneself': const SelfMessageEditPage(),
  };
  for (final MapEntry(key: name, value: page) in editors.entries) {
    testWidgets('the $name editor asks before dropping what was typed', (
      tester,
    ) async {
      await open(tester, page);
      await tester.enterText(find.byType(TextField).last, '  ');
      await goBack(tester);
      expect(editor, findsNothing, reason: 'spaces alone are not saved');

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'quelques mots');
      await goBack(tester);
      expect(question, findsOneWidget);
      await tester.tap(find.text('Rester'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextField, 'quelques mots'), findsOneWidget);
    });
  }

  testWidgets('a choice made with a chip or a slider counts as a change', (
    tester,
  ) async {
    await open(tester, const CrisisEntryEditPage());
    await tester.tap(find.widgetWithText(FilterChip, 'Bruit'));
    await tester.pump();
    await goBack(tester);
    expect(question, findsOneWidget);
    await tester.tap(find.text('Quitter'));
    await tester.pumpAndSettle();
    expect(editor, findsNothing);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Slider).first);
    await tester.pump();
    await goBack(tester);
    expect(question, findsOneWidget);
  });

  testWidgets('an entry opened and left as it was does not ask', (
    tester,
  ) async {
    await open(
      tester,
      ThoughtRecordEditPage(
        record: ThoughtRecord(
          id: 'a',
          at: DateTime(2026, 12, 1),
          situation: 'Réunion',
          emotion: 'Peur',
          intensityBefore: 7,
          automaticThought: 'Je vais bloquer',
          evidenceFor: '',
          evidenceAgainst: '',
          balancedThought: '',
          intensityAfter: null,
        ),
      ),
    );
    await goBack(tester);

    expect(editor, findsNothing);
    expect(question, findsNothing);
  });

  testWidgets('an empty solution or step added to a form is not a change', (
    tester,
  ) async {
    await open(tester, const ProblemEditPage());
    await tester.tap(find.text('Ajouter une solution'));
    await tester.pumpAndSettle();
    await goBack(tester);
    expect(editor, findsNothing);

    await tester.pumpWidget(const SizedBox());
    await open(tester, const LadderEditPage());
    await tester.tap(find.text('Ajouter une étape'));
    await tester.pumpAndSettle();
    await goBack(tester);
    expect(editor, findsNothing);
  });

  testWidgets('a night loaded from the log is not an unsaved change', (
    tester,
  ) async {
    useTallView(tester);
    final yesterday = DateUtils.dateOnly(DateTime.now())
        .subtract(const Duration(days: 1));
    final db = testDatabase();
    await sleepEntries.save(
      db,
      SleepEntry(
        night: yesterday,
        bedTime: 22 * 60,
        wakeTime: 6 * 60,
        latency: 15,
        awakenings: 3,
        quality: 4,
      ),
    );
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Journal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Noter ma nuit'));
    await tester.pumpAndSettle();
    expect(find.text('8 h 00 au lit'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.event));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    String two(int n) => '$n'.padLeft(2, '0');
    await tester.enterText(
      find.byType(TextField),
      '${two(yesterday.day)}/${two(yesterday.month)}/${yesterday.year}',
    );
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('8 h 00 au lit'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);

    await goBack(tester);
    expect(editor, findsNothing);
    expect(question, findsNothing);

    await tester.tap(find.text('Noter ma nuit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('10 à 20 min'));
    await tester.pump();
    await goBack(tester);
    expect(question, findsOneWidget);
  });
}
