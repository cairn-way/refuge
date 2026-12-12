import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/home_shell.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/colors.dart';

class RefugeApp extends StatelessWidget {
  const RefugeApp({super.key, this.locale, this.home = const HomeShell()});

  final Locale? locale;
  final Widget home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(colorSchemeSeed: AppColors.seed, fontFamily: 'Roboto'),
      darkTheme: ThemeData(
        colorSchemeSeed: AppColors.seed,
        brightness: Brightness.dark,
        fontFamily: 'Roboto',
      ),
      home: home,
    );
  }
}
