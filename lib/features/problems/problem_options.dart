import 'package:refuge/data/models.dart';

/// Drops the options left empty and keeps [chosen] on the same option, by
/// position: two options may share the same text.
({List<ProblemOption> options, int? chosen}) compactOptions(
  List<ProblemOption> raw,
  int? chosen,
) {
  final options = <ProblemOption>[];
  int? newChosen;
  for (final (i, o) in raw.indexed) {
    if (o.text.isEmpty) continue;
    if (i == chosen) newChosen = options.length;
    options.add(o);
  }
  return (options: options, chosen: newChosen);
}
