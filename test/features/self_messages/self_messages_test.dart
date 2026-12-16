import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/collections.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/features/self_messages/recording.dart';
import 'package:refuge/features/self_messages/self_message_edit_page.dart';
import 'package:refuge/features/self_messages/self_messages_page.dart';
import 'package:refuge/services/screen_awake.dart';

import '../../helpers.dart';

Future<void> addText(AppDatabase db, String id, int position) async {
  final container = ProviderContainer(
    overrides: [databaseProvider.overrideWithValue(db)],
  );
  addTearDown(container.dispose);
  await container.read(selfMessagesProvider.future);
  await container
      .read(selfMessagesProvider.notifier)
      .saveWith(
        SelfMessage(
          id: id,
          position: position,
          kind: SelfMessageKind.text,
          body: id,
        ),
        null,
      );
}

void main() {
  testWidgets('a written message is added to the list', (tester) async {
    useTallView(tester);
    final db = testDatabase();
    await tester.pumpWidget(testRoute(db, const SelfMessagesPage()));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text("Aucun message pour l'instant."), findsOneWidget);

    await tester.tap(find.text('Écrire'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      "Ce que j'ai perçu n'est pas forcément la réalité.",
    );
    await tester.pump();
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(
      find.text("Ce que j'ai perçu n'est pas forcément la réalité."),
      findsOneWidget,
    );
    expect((await selfMessages.all(db)).single.position, 0);
  });

  testWidgets('the plan shows the messages one at a time, in order', (
    tester,
  ) async {
    final db = testDatabase();
    await addText(db, "Je n'ai rien à régler maintenant.", 0);
    await addText(db, 'Ça passe toujours.', 1);
    await tester.pumpWidget(
      testRoute(
        db,
        const CrisisPlanView(plan: CrisisPlan()),
        overrides: [screenAwakeProvider.overrideWithValue(FakeScreen())],
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mes messages'));
    await tester.pumpAndSettle();
    expect(find.text('1 sur 2'), findsOneWidget);
    expect(find.text("Je n'ai rien à régler maintenant."), findsOneWidget);
    expect(find.text('Précédent'), findsNothing);

    await tester.tap(find.text('Message suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Ça passe toujours.'), findsOneWidget);
    expect(find.text('Message suivant'), findsNothing);

    await tester.tap(find.text('Précédent'));
    await tester.pumpAndSettle();
    expect(find.text('1 sur 2'), findsOneWidget);
  });

  testWidgets('without messages the plan has no button for them', (
    tester,
  ) async {
    await tester.pumpWidget(
      testRoute(
        testDatabase(),
        const CrisisPlanView(plan: CrisisPlan(whatHelps: 'Casque')),
        overrides: [screenAwakeProvider.overrideWithValue(FakeScreen())],
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Mes messages'), findsNothing);
  });

  testWidgets('a film is saved with the message it belongs to', (tester) async {
    final db = testDatabase();
    await tester.pumpWidget(
      testRoute(
        db,
        SelfMessageEditPage(
          kind: SelfMessageKind.video,
          recording: Recording(
            mime: 'video/mp4',
            bytes: Uint8List(8),
            seconds: 5,
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    // The player keeps a spinner turning while it loads.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    final message = (await selfMessages.all(db)).single;
    expect(message.kind, SelfMessageKind.video);
    expect(message.seconds, 5);
    final media = (await mediaFiles.all(db)).single;
    expect(media.id, message.id);
    expect(media.bytes, hasLength(8));
  });
}
