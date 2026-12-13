import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';

import '../../helpers.dart';

final offer = find.text('Après la crise');

Future<DateTime> saveCrisis(AppDatabase db, {required int daysAgo}) async {
  final at = DateUtils.dateOnly(DateTime.now())
      .subtract(Duration(days: daysAgo));
  await crisisEntries.save(
    db,
    CrisisEntry(
      id: 'c',
      at: at,
      kind: CrisisKind.meltdown,
      triggers: const ['noise'],
      situation: 'Gare, 18 h',
      warningSigns: '',
      helped: '',
      madeWorse: '',
    ),
  );
  return at;
}

Future<void> openTab(WidgetTester tester, AppDatabase db, String tab) async {
  useTallView(tester);
  await tester.pumpWidget(testApp(db));
  await tester.pumpAndSettle();
  await tester.tap(find.text(tab));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the journal offers the exercise after a recent crisis', (
    tester,
  ) async {
    final db = testDatabase();
    await saveCrisis(db, daysAgo: 1);
    await openTab(tester, db, 'Journal');

    await tester.tap(find.text('Essayer'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Après la crise du'), findsOneWidget);
    expect(find.textContaining("d'autres adultes autistes"), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Gare, 18 h'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Ce que je me dis maintenant'),
      "J'ai tenu aussi longtemps que j'ai pu",
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    final note = (await compassionNotes.all(db)).single;
    expect(note.crisis, 'c');
    expect(note.event, 'Gare, 18 h');
    expect(offer, findsNothing);

    await tester.tap(find.text('Pensées'));
    await tester.pumpAndSettle();
    expect(find.text("J'ai tenu aussi longtemps que j'ai pu"), findsOneWidget);
  });

  testWidgets('declining hides the offer until a later crisis', (tester) async {
    final db = testDatabase();
    final at = await saveCrisis(db, daysAgo: 2);
    await openTab(tester, db, 'Journal');

    await tester.tap(find.text('Pas cette fois'));
    await tester.pumpAndSettle();
    expect(offer, findsNothing);
    expect((await compassionOffer.read(db)).declinedUpTo, at);

    await tester.tap(find.text('Noter une crise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    expect(offer, findsOneWidget);
  });

  testWidgets('a crisis from more than a week ago is not followed up', (
    tester,
  ) async {
    final db = testDatabase();
    await saveCrisis(db, daysAgo: 8);
    await openTab(tester, db, 'Journal');

    expect(find.text('Meltdown'), findsOneWidget);
    expect(offer, findsNothing);
  });

  testWidgets('a rating that went up says to stop for today', (tester) async {
    final db = testDatabase();
    await openTab(tester, db, 'Pensées');

    await tester.tap(find.text('Écrire'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Après la crise du'), findsNothing);
    expect(find.textContaining("d'autres adultes autistes"), findsNothing);
    await tester.enterText(
      find.widgetWithText(TextField, 'Ce que je me dis depuis'),
      "J'ai tout gâché",
    );
    final sliders = find.byType(Slider);
    await tester.tapAt(
      tester.getRect(sliders.at(0)).centerLeft + const Offset(80, 0),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining("plus fort qu'au début"), findsNothing);
    await tester.tapAt(
      tester.getRect(sliders.at(1)).centerRight - const Offset(30, 0),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining("plus fort qu'au début"), findsOneWidget);
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    final note = (await compassionNotes.all(db)).single;
    expect(note.crisis, isNull);
    expect(note.blameAfter, greaterThan(note.blameBefore!));
    expect(find.text("J'ai tout gâché"), findsOneWidget);
  });

  testWidgets('a note is listed with its ratings and can be deleted', (
    tester,
  ) async {
    final db = testDatabase();
    await compassionNotes.save(
      db,
      CompassionNote(
        id: 'n',
        at: DateTime(2026, 12, 1),
        toFriend: 'Tu étais épuisé',
        blameBefore: 8,
        blameAfter: 3,
      ),
    );
    await openTab(tester, db, 'Pensées');

    expect(find.textContaining('8 → 3'), findsOneWidget);
    await tester.tap(find.text('Tu étais épuisé'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer').last);
    await tester.pumpAndSettle();

    expect(await compassionNotes.all(db), isEmpty);
    expect(find.text('Tu étais épuisé'), findsNothing);
  });
}
