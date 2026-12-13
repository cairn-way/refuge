import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/compassion/compassion_offer.dart';

CrisisEntry crisis(String id, DateTime at) => CrisisEntry(
  id: id,
  at: at,
  kind: CrisisKind.meltdown,
  triggers: const [],
  situation: '',
  warningSigns: '',
  helped: '',
  madeWorse: '',
);

void main() {
  final now = DateTime(2026, 12, 10, 18);

  CrisisEntry? followUp(
    List<CrisisEntry> crises, {
    List<CompassionNote> notes = const [],
    DateTime? declinedUpTo,
  }) => crisisToFollowUp(
    crises: crises,
    notes: notes,
    declinedUpTo: declinedUpTo,
    now: now,
  );

  CompassionNote noteFor(String crisis) =>
      CompassionNote(id: 'n', at: now, crisis: crisis);

  test('the latest crisis of the last week is followed up', () {
    final earlier = crisis('earlier', DateTime(2026, 12, 5));
    final latest = crisis('latest', DateTime(2026, 12, 9));
    expect(followUp([latest, earlier])?.id, 'latest');
    expect(followUp([]), isNull);
  });

  test('a crisis older than a week is not', () {
    expect(followUp([crisis('a', DateTime(2026, 12, 3, 17))]), isNull);
    expect(followUp([crisis('a', DateTime(2026, 12, 3, 19))])?.id, 'a');
  });

  test('a note written for the latest crisis ends the offer', () {
    final a = crisis('a', DateTime(2026, 12, 8));
    final b = crisis('b', DateTime(2026, 12, 9));
    expect(followUp([a, b], notes: [noteFor('b')]), isNull);
    expect(followUp([a, b], notes: [noteFor('a')])?.id, 'b');
  });

  test('declining holds until a later crisis', () {
    final a = crisis('a', DateTime(2026, 12, 8));
    final b = crisis('b', DateTime(2026, 12, 9));
    expect(followUp([a], declinedUpTo: a.at), isNull);
    expect(followUp([a, b], declinedUpTo: a.at)?.id, 'b');
    expect(followUp([a, b], declinedUpTo: b.at), isNull);
  });
}
