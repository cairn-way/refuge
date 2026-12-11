import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

/// The web build is for trying the app out: the database lives in the
/// browser storage and is not encrypted.
Future<QueryExecutor> openExecutor() async {
  final result = await WasmDatabase.open(
    databaseName: 'refuge',
    sqlite3Uri: Uri.parse('sqlite3.wasm'),
    driftWorkerUri: Uri.parse('drift_worker.js'),
  );
  return result.resolvedExecutor;
}
