import 'package:refuge/data/models.dart';

/// How long after a crisis the exercise is still offered.
const offerWindow = Duration(days: 7);

/// The latest recent crisis, unless it already has a note or was declined.
CrisisEntry? crisisToFollowUp({
  required List<CrisisEntry> crises,
  required List<CompassionNote> notes,
  required DateTime? declinedUpTo,
  required DateTime now,
}) {
  final recent = crises.where((c) => now.difference(c.at) < offerWindow);
  if (recent.isEmpty) return null;
  final latest = recent.reduce((a, b) => b.at.isAfter(a.at) ? b : a);
  if (declinedUpTo != null && !latest.at.isAfter(declinedUpTo)) return null;
  if (notes.any((n) => n.crisis == latest.id)) return null;
  return latest;
}
