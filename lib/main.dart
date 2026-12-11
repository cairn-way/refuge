import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/app.dart';
import 'package:refuge/data/connection/connection.dart';
import 'package:refuge/data/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase(await openExecutor());
  final locale = PlatformDispatcher.instance.locale.languageCode == 'fr'
      ? const Locale('fr')
      : const Locale('en');
  runApp(
    ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: RefugeApp(locale: locale),
    ),
  );
}
