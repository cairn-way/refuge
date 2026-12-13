import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/ui/ui.dart';

import '../helpers.dart';

class _Form extends StatefulWidget {
  const _Form(this.saved);

  final List<String> saved;

  @override
  State<_Form> createState() => _FormState();
}

class _FormState extends State<_Form> {
  final _note = TextEditingController(text: 'avant');

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => EditorScaffold(
    title: 'Fiche',
    values: () => [_note.text.trim()],
    onSave: () async => widget.saved.add(_note.text),
    children: [NoteField(controller: _note, label: 'Note')],
  );
}

const question =
    'Quitter sans enregistrer ? Ce que vous venez de saisir sera perdu.';
final form = find.byType(_Form);

Future<List<String>> openForm(WidgetTester tester) async {
  final saved = <String>[];
  await tester.pumpWidget(testRoute(testDatabase(), _Form(saved)));
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return saved;
}

Future<void> goBack(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('an untouched form is left at once', (tester) async {
    await openForm(tester);
    await goBack(tester);

    expect(form, findsNothing);
    expect(find.text(question), findsNothing);
  });

  testWidgets('leaving a changed form asks, and staying keeps the text', (
    tester,
  ) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextField), 'après');
    await goBack(tester);

    expect(find.text(question), findsOneWidget);
    await tester.tap(find.text('Rester'));
    await tester.pumpAndSettle();
    expect(form, findsOneWidget);
    expect(find.text('après'), findsOneWidget);
  });

  testWidgets('choosing to leave drops the change', (tester) async {
    final saved = await openForm(tester);
    await tester.enterText(find.byType(TextField), 'après');
    await goBack(tester);
    await tester.tap(find.text('Quitter'));
    await tester.pumpAndSettle();

    expect(form, findsNothing);
    expect(saved, isEmpty);
  });

  testWidgets('the system back gesture asks too', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextField), 'après');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text(question), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(question), findsNothing);
    expect(form, findsOneWidget);
  });

  testWidgets('a change that was undone is not a change', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextField), 'après');
    await tester.enterText(find.byType(TextField), ' avant ');
    await goBack(tester);

    expect(form, findsNothing);
  });

  testWidgets('saving closes the form without asking', (tester) async {
    final saved = await openForm(tester);
    await tester.enterText(find.byType(TextField), 'après');
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(saved, ['après']);
    expect(form, findsNothing);
    expect(find.text(question), findsNothing);
  });
}
