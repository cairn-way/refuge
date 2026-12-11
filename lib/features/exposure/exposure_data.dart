import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';

/// Easiest first, so the ladder reads in the order it is climbed.
List<ExposureStep> stepsByFear(List<ExposureStep> steps) =>
    [...steps]..sort((a, b) => (a.fear ?? 11).compareTo(b.fear ?? 11));

List<ExposureAttempt> attemptsFor(
  List<ExposureAttempt> attempts, {
  required String ladder,
  String? step,
}) => [
  for (final a in attempts)
    if (a.ladder == ladder && (step == null || a.step == step)) a,
]..sort((a, b) => b.at.compareTo(a.at));

Future<void> saveLadder(WidgetRef ref, ExposureLadder ladder) async {
  await ref.read(exposureLaddersProvider.notifier).save(ladder);
  final kept = {for (final s in ladder.steps) s.id};
  await _removeAttempts(
    ref,
    (a) => a.ladder == ladder.id && !kept.contains(a.step),
  );
}

Future<void> deleteLadder(WidgetRef ref, ExposureLadder ladder) async {
  await _removeAttempts(ref, (a) => a.ladder == ladder.id);
  await ref.read(exposureLaddersProvider.notifier).remove(ladder.id);
}

Future<void> _removeAttempts(
  WidgetRef ref,
  bool Function(ExposureAttempt) test,
) async {
  final notifier = ref.read(exposureAttemptsProvider.notifier);
  for (final a in await ref.read(exposureAttemptsProvider.future)) {
    if (test(a)) await notifier.remove(a.id);
  }
}
