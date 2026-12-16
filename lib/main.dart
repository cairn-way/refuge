import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/startup.dart';
import 'package:refuge/data/connection/connection.dart';
import 'package:refuge/services/media/media.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final locale = PlatformDispatcher.instance.locale.languageCode == 'fr'
      ? const Locale('fr')
      : const Locale('en');
  clearPlayableMedia();
  runApp(Startup(store: dataStore, locale: locale));
}
