import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/short_list.dart';

Widget _app(int count) => MaterialApp(
  locale: const Locale('fr'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(
    body: SingleChildScrollView(
      child: ShortList(children: [for (var i = 0; i < count; i++) Text('$i')]),
    ),
  ),
);

void main() {
  testWidgets('a long history shows its latest entries first', (tester) async {
    await tester.pumpWidget(_app(8));

    expect(find.text('4'), findsOneWidget);
    expect(find.text('5'), findsNothing);
    await tester.tap(find.text('Tout voir (8)'));
    await tester.pump();
    expect(find.text('7'), findsOneWidget);
    await tester.tap(find.text('Voir moins'));
    await tester.pump();
    expect(find.text('7'), findsNothing);
  });

  testWidgets('a short history has no button', (tester) async {
    await tester.pumpWidget(_app(5));

    expect(find.text('4'), findsOneWidget);
    expect(find.byType(TextButton), findsNothing);
  });
}
