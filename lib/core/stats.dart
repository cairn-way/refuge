double? mean(Iterable<num> values) {
  if (values.isEmpty) return null;
  var sum = 0.0;
  for (final v in values) {
    sum += v;
  }
  return sum / values.length;
}

/// The [n] most frequent values, most frequent first.
List<MapEntry<T, int>> topCounts<T>(Iterable<T> values, [int n = 5]) {
  final counts = <T, int>{};
  for (final v in values) {
    counts[v] = (counts[v] ?? 0) + 1;
  }
  return (counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))
      .take(n)
      .toList();
}
