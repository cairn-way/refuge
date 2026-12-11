import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/activities/activity_stats.dart';

Activity done(String title, int pleasure, int mastery) => Activity(
  id: '$title$pleasure$mastery',
  title: title,
  plannedFor: DateTime(2026, 12, 1),
  doneAt: DateTime(2026, 12, 1, 18),
  pleasure: pleasure,
  mastery: mastery,
);

void main() {
  test('needs five done activities before ranking', () {
    expect(
      bestActivities([for (var i = 0; i < 4; i++) done('Marcher', 9, 9)]),
      isEmpty,
    );
  });

  test('keeps the best of each title, best first', () {
    final best = bestActivities([
      done('Marcher', 3, 3),
      done('marcher ', 8, 7),
      done('Lire', 5, 5),
      done('Cuisiner', 9, 9),
      done('Ranger', 2, 1),
      done('Appeler Paul', 6, 2),
    ]);
    expect(best.map((a) => a.title), ['Cuisiner', 'marcher ', 'Lire']);
  });
}
