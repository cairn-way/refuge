import 'package:drift/drift.dart' show QueryExecutor, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/startup.dart';
import 'package:refuge/data/backup.dart';
import 'package:refuge/data/collections.dart';
import 'package:refuge/data/connection/store.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/features/backup/backup_file.dart';

import '../helpers.dart';

const title = "Refuge n'arrive pas à ouvrir vos données";

/// A store whose data stays unreadable until it is set aside.
class BrokenStore {
  BrokenStore(this.failure);

  final Object failure;
  var opened = 0;
  var setAside = 0;

  late final store = DataStore(
    open: () async {
      opened++;
      if (setAside == 0) throw failure;
      return NativeDatabase.memory();
    },
    setAside: () async => setAside++,
  );
}

Future<void> pumpStartup(
  WidgetTester tester,
  DataStore store, {
  BackupFile? backup,
}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  await tester.pumpWidget(
    Startup(
      store: store,
      locale: const Locale('fr'),
      pickBackup: (_) async => backup,
    ),
  );
  await tester.pumpAndSettle();
}

/// Key derivation runs in an isolate, which only answers in real time.
Future<void> pumpUntil(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 200 && finder.evaluate().isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

Future<BackupFile> backupWithPlan(WidgetTester tester, String password) async {
  final source = testDatabase();
  await crisisPlan.write(source, const CrisisPlan(safePlace: 'chambre'));
  final data = await exportData(source);
  final bytes = await tester.runAsync(
    () => const BackupCodec(iterations: 1).encode(data, 'bon mot de passe'),
  );
  return (bytes: bytes!, password: password);
}

Finder inDialog(String text) =>
    find.descendant(of: find.byType(AlertDialog), matching: find.text(text));

void main() {
  testWidgets('the app starts once its data opens', (tester) async {
    await pumpStartup(
      tester,
      DataStore(open: () async => NativeDatabase.memory()),
    );

    expect(find.text('Soupir cyclique'), findsOneWidget);
    expect(find.text(title), findsNothing);
  });

  testWidgets('a lost key shows a way out, with the help lines in reach', (
    tester,
  ) async {
    final broken = BrokenStore(const KeyException(KeyProblem.lost));
    await pumpStartup(tester, broken.store);

    expect(find.text(title), findsOneWidget);
    expect(find.textContaining("n'est plus dans le trousseau"), findsOneWidget);
    expect(find.textContaining('database key lost'), findsOneWidget);
    expect(find.text('Soupir cyclique'), findsNothing);
    expect(
      find.widgetWithText(FilledButton, 'Restaurer une sauvegarde'),
      findsOneWidget,
    );

    await tester.tap(find.text('Aide'));
    await tester.pumpAndSettle();
    expect(find.text('Appeler le 3114'), findsOneWidget);
  });

  testWidgets('trying again opens the app when the key store answers', (
    tester,
  ) async {
    var attempts = 0;
    Future<QueryExecutor> open() async {
      if (attempts++ == 0) {
        throw const KeyException(KeyProblem.unreadable, 'locked');
      }
      return NativeDatabase.memory();
    }

    await pumpStartup(tester, DataStore(open: open, setAside: () async {}));
    expect(find.textContaining('ne répond pas'), findsOneWidget);

    await tester.tap(find.text('Repartir de zéro'));
    await tester.pumpAndSettle();
    expect(find.textContaining('la clé de chiffrement sera effacée'), findsOne);
    await tester.tap(inDialog('Annuler'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Réessayer'));
    await tester.pumpAndSettle();
    expect(find.text('Soupir cyclique'), findsOneWidget);
  });

  testWidgets('a database that fails to open shows the same way out', (
    tester,
  ) async {
    await pumpStartup(
      tester,
      DataStore(
        open: () async =>
            NativeDatabase.memory(setup: (_) => throw StateError('damaged')),
        setAside: () async {},
      ),
    );

    expect(find.text(title), findsOneWidget);
    expect(find.textContaining('illisible'), findsOneWidget);
    expect(find.textContaining('damaged'), findsOneWidget);
  });

  testWidgets('only trying again is offered where data cannot be set aside', (
    tester,
  ) async {
    await pumpStartup(
      tester,
      DataStore(open: () async => throw StateError('no storage')),
    );

    expect(find.widgetWithText(FilledButton, 'Réessayer'), findsOneWidget);
    expect(find.text('Restaurer une sauvegarde'), findsNothing);
    expect(find.text('Repartir de zéro'), findsNothing);
  });

  testWidgets('starting over asks first, then opens an empty app', (
    tester,
  ) async {
    final broken = BrokenStore(const KeyException(KeyProblem.lost));
    await pumpStartup(tester, broken.store);

    await tester.tap(find.text('Repartir de zéro'));
    await tester.pumpAndSettle();
    expect(find.textContaining('sera effacée'), findsNothing);
    await tester.tap(inDialog('Annuler'));
    await tester.pumpAndSettle();
    expect(broken.setAside, 0);
    expect(find.text(title), findsOneWidget);

    await tester.tap(find.text('Repartir de zéro'));
    await tester.pumpAndSettle();
    await tester.tap(inDialog('Repartir de zéro'));
    await tester.pumpAndSettle();
    expect(broken.setAside, 1);
    expect(find.text('Soupir cyclique'), findsOneWidget);
  });

  testWidgets('a backup restored from the way out fills the new database', (
    tester,
  ) async {
    final broken = BrokenStore(const KeyException(KeyProblem.lost));
    await pumpStartup(
      tester,
      broken.store,
      backup: await backupWithPlan(tester, 'bon mot de passe'),
    );

    await tester.tap(find.text('Restaurer une sauvegarde'));
    await pumpUntil(tester, inDialog('Restaurer'));
    expect(broken.setAside, 0);
    await tester.tap(inDialog('Restaurer'));
    await tester.pumpAndSettle();

    expect(broken.setAside, 1);
    await tester.tap(find.text('Journal'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, 'Ouvrir'), findsOneWidget);
  });

  testWidgets('a wrong backup password leaves the data where it is', (
    tester,
  ) async {
    final broken = BrokenStore(const KeyException(KeyProblem.lost));
    await pumpStartup(
      tester,
      broken.store,
      backup: await backupWithPlan(tester, 'mauvais mot de passe'),
    );

    await tester.tap(find.text('Restaurer une sauvegarde'));
    await pumpUntil(tester, find.text('Mot de passe incorrect.'));

    expect(find.text('Mot de passe incorrect.'), findsOneWidget);
    expect(broken.setAside, 0);
    expect(find.text(title), findsOneWidget);
  });
}
