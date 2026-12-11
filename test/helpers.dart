import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/app.dart';
import 'package:refuge/data/collections.dart';
import 'package:refuge/data/database.dart';

AppDatabase testDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final db = AppDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  return db;
}

Widget testApp(
  AppDatabase db, {
  Locale locale = const Locale('fr'),
  List<Override> overrides = const [],
}) => ProviderScope(
  overrides: [databaseProvider.overrideWithValue(db), ...overrides],
  child: RefugeApp(locale: locale),
);

void useTallView(WidgetTester tester) {
  tester.view.physicalSize = const Size(1000, 4000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<String> storedJson(AppDatabase db, String name) async {
  for (final c in entryCollections) {
    if (c.name == name) return jsonEncode(await c.export(db));
  }
  for (final d in settingDocuments) {
    if (d.name == name) return jsonEncode(await d.export(db));
  }
  throw ArgumentError.value(name);
}
