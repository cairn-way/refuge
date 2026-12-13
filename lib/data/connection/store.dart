import 'package:drift/drift.dart';

/// How the stored data is reached on this platform.
class DataStore {
  const DataStore({required this.open, this.setAside});

  final Future<QueryExecutor> Function() open;

  /// Moves the current data out of the way so that the next [open] starts
  /// empty. Null where the platform cannot do it.
  final Future<void> Function()? setAside;
}

enum KeyProblem { unreadable, lost }

/// The database key cannot be used. The database itself was left untouched.
class KeyException implements Exception {
  const KeyException(this.problem, [this.cause]);

  final KeyProblem problem;
  final Object? cause;

  @override
  String toString() =>
      'database key ${problem.name}${cause == null ? '' : ' ($cause)'}';
}
