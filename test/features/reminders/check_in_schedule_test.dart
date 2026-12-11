import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/reminders/check_in_schedule.dart';

import 'fake_scheduler.dart';

QuestionnaireResult result(String q, DateTime at) => QuestionnaireResult(
  id: '$q$at',
  at: at,
  questionnaire: q,
  answers: const [],
);

const texts = ReminderTexts(
  channelName: 'c',
  activityTitle: 't',
  activityBody: 'b',
  checkInTitle: 't',
  checkInBody: 'b',
);

void main() {
  group('check-in reminder', () {
    const on = ReminderSettings(
      checkIn: true,
      checkInTime: (hour: 18, minute: 30),
    );
    final now = DateTime(2026, 12, 9, 12);

    test('comes two weeks after the last PHQ-9 or GAD-7', () {
      final next = nextCheckIn(
        now: now,
        settings: on,
        results: [
          result('phq9', DateTime(2026, 12, 1, 9)),
          result('gad7', DateTime(2026, 12, 3, 20)),
          result('aq10', DateTime(2026, 12, 8)),
        ],
      );
      expect(next, DateTime(2026, 12, 17, 18, 30));
    });

    test('repeats weekly while overdue', () {
      final next = nextCheckIn(
        now: now,
        settings: on,
        results: [result('phq9', DateTime(2026, 11, 1))],
      );
      expect(next, DateTime(2026, 12, 13, 18, 30));
    });

    test('starts from the day it was turned on', () {
      final next = nextCheckIn(
        now: now,
        settings: on.copyWith(checkInSince: () => DateTime(2026, 12, 9, 11)),
        results: const [],
      );
      expect(next, DateTime(2026, 12, 23, 18, 30));
    });

    test('is off when disabled', () {
      expect(
        nextCheckIn(
          now: now,
          settings: const ReminderSettings(),
          results: [result('phq9', now)],
        ),
        isNull,
      );
    });
  });

  test('sync schedules and cancels', () async {
    final scheduler = FakeScheduler();
    final now = DateTime(2026, 12, 9, 12);
    await syncReminders(
      scheduler: scheduler,
      settings: ReminderSettings(
        activity: true,
        checkIn: true,
        checkInSince: now,
      ),
      results: const [],
      texts: texts,
      now: now,
    );
    expect(scheduler.dailies[activityReminderId], (hour: 10, minute: 0));
    expect(scheduler.onces[checkInReminderId], DateTime(2026, 12, 23, 18));

    await syncReminders(
      scheduler: scheduler,
      settings: const ReminderSettings(),
      results: const [],
      texts: texts,
      now: now,
    );
    expect(scheduler.dailies, isEmpty);
    expect(scheduler.onces, isEmpty);
  });

  test('settings survive JSON', () {
    final s = ReminderSettings(
      activity: true,
      activityTime: (hour: 7, minute: 15),
      checkIn: true,
      checkInSince: DateTime(2026, 12, 9),
    );
    final back = ReminderSettings.fromJson(
      jsonDecode(jsonEncode(s.toJson())) as Map<String, Object?>,
    );
    expect(back.toJson(), s.toJson());
  });
}
