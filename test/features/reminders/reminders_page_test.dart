import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/features/reminders/check_in_schedule.dart';
import 'package:refuge/services/notifications.dart';

import '../../helpers.dart';
import 'fake_scheduler.dart';

void main() {
  testWidgets('turning on the activity reminder schedules it', (tester) async {
    final db = testDatabase();
    final scheduler = FakeScheduler();
    await tester.pumpWidget(
      testApp(
        db,
        overrides: [reminderSchedulerProvider.overrideWithValue(scheduler)],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rappels'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Activité du jour'));
    await tester.pumpAndSettle();
    expect(find.text('Heure : 10:00'), findsOneWidget);
    expect(scheduler.dailies[activityReminderId], (hour: 10, minute: 0));
    expect(await storedJson(db, 'reminders'), contains('"activity":true'));

    await tester.tap(find.text('Activité du jour'));
    await tester.pumpAndSettle();
    expect(scheduler.dailies, isEmpty);
  });
}
