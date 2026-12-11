import 'package:refuge/content/bilingual.dart';
import 'package:refuge/content/breathing.dart';
import 'package:refuge/content/relaxation.dart';

abstract interface class SoothingExercise {
  String get id;
  Bilingual get name;
  Bilingual get summary;
  Bilingual get instructions;
  Duration get duration;
  String get evidenceId;
}

const List<SoothingExercise> soothingExercises = [
  ...breathingProtocols,
  progressiveRelaxation,
];

SoothingExercise? exerciseById(String id) {
  for (final e in soothingExercises) {
    if (e.id == id) return e;
  }
  return null;
}
