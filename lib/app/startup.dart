import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/app.dart';
import 'package:refuge/app/recovery_page.dart';
import 'package:refuge/data/backup.dart';
import 'package:refuge/data/connection/store.dart';
import 'package:refuge/data/database.dart';
import 'package:refuge/features/backup/backup_file.dart';

/// Opens the stored data, then starts the app on it. When the data cannot be
/// opened, shows a way out instead of an app that fails on every screen.
class Startup extends StatefulWidget {
  const Startup({
    super.key,
    required this.store,
    this.locale,
    this.pickBackup = askForBackup,
  });

  final DataStore store;
  final Locale? locale;
  final BackupPicker pickBackup;

  @override
  State<Startup> createState() => _StartupState();
}

class _StartupState extends State<Startup> {
  AppDatabase? _db;
  Object? _failure;

  @override
  void initState() {
    super.initState();
    _launch(_open);
  }

  @override
  void dispose() {
    _db?.close();
    super.dispose();
  }

  Future<AppDatabase> _open() async {
    final db = AppDatabase(await widget.store.open());
    try {
      await db.checkReadable();
    } catch (_) {
      await db.close();
      rethrow;
    }
    return db;
  }

  Future<void> _launch(Future<AppDatabase> Function() open) async {
    if (_failure != null) setState(() => _failure = null);
    try {
      final db = await open();
      if (mounted) {
        setState(() => _db = db);
      } else {
        await db.close();
      }
    } catch (error) {
      if (mounted) setState(() => _failure = error);
    }
  }

  Future<AppDatabase> _openEmpty() async {
    await widget.store.setAside!();
    return _open();
  }

  Future<AppDatabase> _openRestored(Map<String, Object?> data) async {
    final db = await _openEmpty();
    try {
      await importData(db, data);
    } catch (_) {
      await db.close();
      rethrow;
    }
    return db;
  }

  @override
  Widget build(BuildContext context) {
    final db = _db;
    if (db != null) {
      return ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: RefugeApp(locale: widget.locale),
      );
    }
    final failure = _failure;
    final canSetAside = widget.store.setAside != null;
    return RefugeApp(
      locale: widget.locale,
      home: failure == null
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : RecoveryPage(
              failure: failure,
              onRetry: () => _launch(_open),
              onStartOver: canSetAside ? () => _launch(_openEmpty) : null,
              onRestore: canSetAside
                  ? (data) => _launch(() => _openRestored(data))
                  : null,
              pickBackup: widget.pickBackup,
            ),
    );
  }
}
