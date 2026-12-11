import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/notifications.dart';

final checkInQuestionnaires = {phq9.id, gad7.id};
const checkInInterval = Duration(days: 14);
const _overdueInterval = Duration(days: 7);

DateTime _at(DateTime day, TimeOfDayValue time) =>
    DateTime(day.year, day.month, day.day, time.hour, time.minute);

/// Next check-in reminder: two weeks after the last PHQ-9 or GAD-7, then
/// weekly while it stays overdue.
DateTime? nextCheckIn({
  required DateTime now,
  required ReminderSettings settings,
  required List<QuestionnaireResult> results,
}) {
  if (!settings.checkIn) return null;
  final dates = [
    for (final r in results)
      if (checkInQuestionnaires.contains(r.questionnaire)) r.at,
    ?settings.checkInSince,
  ];
  if (dates.isEmpty) return null;
  final last = dates.reduce((a, b) => a.isAfter(b) ? a : b);
  var due = _at(last.add(checkInInterval), settings.checkInTime);
  while (!due.isAfter(now)) {
    due = _at(due.add(_overdueInterval), settings.checkInTime);
  }
  return due;
}

class ReminderTexts {
  const ReminderTexts({
    required this.channelName,
    required this.activityTitle,
    required this.activityBody,
    required this.checkInTitle,
    required this.checkInBody,
  });

  final String channelName;
  final String activityTitle;
  final String activityBody;
  final String checkInTitle;
  final String checkInBody;
}

const activityReminderId = 1;
const checkInReminderId = 2;

Future<void> syncReminders({
  required ReminderScheduler scheduler,
  required ReminderSettings settings,
  required List<QuestionnaireResult> results,
  required ReminderTexts texts,
  DateTime? now,
}) async {
  if (settings.activity) {
    await scheduler.daily(activityReminderId, settings.activityTime, (
      channel: texts.channelName,
      title: texts.activityTitle,
      body: texts.activityBody,
    ));
  } else {
    await scheduler.cancel(activityReminderId);
  }
  final checkIn = nextCheckIn(
    now: now ?? DateTime.now(),
    settings: settings,
    results: results,
  );
  if (checkIn == null) {
    await scheduler.cancel(checkInReminderId);
  } else {
    await scheduler.once(checkInReminderId, checkIn, (
      channel: texts.channelName,
      title: texts.checkInTitle,
      body: texts.checkInBody,
    ));
  }
}

ReminderTexts reminderTexts(AppLocalizations l10n) => ReminderTexts(
  channelName: l10n.reminderChannel,
  activityTitle: l10n.appTitle,
  activityBody: l10n.activityNotification,
  checkInTitle: l10n.appTitle,
  checkInBody: l10n.checkInNotification,
);
