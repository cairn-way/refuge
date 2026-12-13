import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/services/screen_awake.dart';

import '../../helpers.dart';

List<MethodCall> recordPulses(WidgetTester tester) {
  final pulses = <MethodCall>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'HapticFeedback.vibrate') pulses.add(call);
    return null;
  });
  addTearDown(
    () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return pulses;
}

final start = find.widgetWithText(FilledButton, 'Start');

Future<void> openExercise(
  WidgetTester tester,
  AppDatabase db, {
  required bool relaxation,
  ScreenAwake? screen,
}) async {
  await tester.pumpWidget(
    testApp(
      db,
      locale: const Locale('en'),
      overrides: [
        screenAwakeProvider.overrideWithValue(screen ?? FakeScreen()),
      ],
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(relaxation ? start.last : start.first);
  await tester.pumpAndSettle();
}

Future<void> begin(WidgetTester tester) async {
  await tester.tap(start);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

Future<void> stop(WidgetTester tester) async {
  await tester.tap(find.text('Stop'));
  await tester.pumpAndSettle();
}

void turnAnimationsOff(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

void main() {
  testWidgets('the screen stays on while an exercise runs, and only then', (
    tester,
  ) async {
    final screen = FakeScreen();
    await openExercise(
      tester,
      testDatabase(),
      relaxation: false,
      screen: screen,
    );
    expect(screen.kept, isEmpty);

    await begin(tester);
    expect(screen.kept, [true]);

    await stop(tester);
    expect(screen.kept, [true, false]);
  });

  testWidgets('leaving in the middle of an exercise frees the screen', (
    tester,
  ) async {
    final screen = FakeScreen();
    await openExercise(
      tester,
      testDatabase(),
      relaxation: true,
      screen: screen,
    );
    await begin(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(screen.kept, [true, false]);
  });

  testWidgets('breathing pulses once to breathe in and twice to breathe out', (
    tester,
  ) async {
    final pulses = recordPulses(tester);
    await openExercise(tester, testDatabase(), relaxation: false);
    await begin(tester);
    expect(find.text('Breathe in'), findsOneWidget);
    expect(pulses, hasLength(1));

    await tester.pump(const Duration(seconds: 5));
    expect(find.text('Breathe out slowly'), findsOneWidget);
    expect(pulses, hasLength(2));
    await tester.pump(const Duration(milliseconds: 400));
    expect(pulses, hasLength(3));

    await tester.pump(const Duration(seconds: 5));
    expect(find.text('Breathe in'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    expect(pulses, hasLength(4));

    await stop(tester);
  });

  testWidgets('relaxation pulses twice to release and once to tense again', (
    tester,
  ) async {
    final pulses = recordPulses(tester);
    await openExercise(tester, testDatabase(), relaxation: true);
    await begin(tester);
    expect(find.text('Tense'), findsOneWidget);
    expect(pulses, isEmpty);

    await tester.pump(const Duration(seconds: 8));
    expect(find.text('Release'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    expect(pulses, hasLength(2));

    await tester.pump(const Duration(seconds: 30));
    expect(find.text('Tense'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    expect(pulses, hasLength(3));

    await stop(tester);
  });

  testWidgets('vibrations are turned off once, for every exercise', (
    tester,
  ) async {
    final db = testDatabase();
    final pulses = recordPulses(tester);
    await openExercise(tester, db, relaxation: false);
    expect(find.textContaining('One pulse to breathe in'), findsOneWidget);
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(
      await db.setting('breathing_preferences'),
      '{"view":"circle","vibrate":false}',
    );

    await begin(tester);
    await tester.tap(find.text('Wave'));
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Breathe out slowly'), findsOneWidget);
    expect(pulses, isEmpty);
    expect(
      await db.setting('breathing_preferences'),
      '{"view":"wave","vibrate":false}',
    );
    await stop(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(start.last);
    await tester.pumpAndSettle();
    expect(find.textContaining('One pulse to tense'), findsOneWidget);
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      false,
    );
    await begin(tester);
    await tester.pump(const Duration(seconds: 8));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Release'), findsOneWidget);
    expect(pulses, isEmpty);
    await stop(tester);
  });

  testWidgets('the vibration switch is not shown where nothing vibrates', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    await openExercise(tester, testDatabase(), relaxation: false);
    final shown = find.byType(SwitchListTile).evaluate().isNotEmpty;
    debugDefaultTargetPlatformOverride = null;

    expect(shown, isFalse);
  });

  test('vibrations are on until they are turned off', () {
    expect(BreathingPreferences.fromJson(const {'view': 'wave'}).vibrate, true);
    expect(
      BreathingPreferences.fromJson(const {'vibrate': false}).vibrate,
      false,
    );
  });

  testWidgets('with animations turned off, breathing counts the seconds', (
    tester,
  ) async {
    turnAnimationsOff(tester);
    await openExercise(tester, testDatabase(), relaxation: false);
    expect(find.textContaining('Animations are turned off'), findsOneWidget);

    await begin(tester);
    expect(find.byType(SegmentedButton<BreathingView>), findsNothing);
    expect(find.text('Breathe in'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('3'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Breathe out slowly'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);

    await stop(tester);
  });

  testWidgets('with animations turned off, relaxation counts the seconds', (
    tester,
  ) async {
    turnAnimationsOff(tester);
    await openExercise(tester, testDatabase(), relaxation: true);
    expect(find.textContaining('Animations are turned off'), findsNothing);

    await begin(tester);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.text('7'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('5'), findsOneWidget);

    await stop(tester);
  });

  testWidgets('with animations left on, the guides move', (tester) async {
    await openExercise(tester, testDatabase(), relaxation: false);
    expect(find.textContaining('Animations are turned off'), findsNothing);
    await begin(tester);
    expect(find.byType(SegmentedButton<BreathingView>), findsOneWidget);
    expect(find.text('5'), findsNothing);
    await stop(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(start.last);
    await tester.pumpAndSettle();
    await begin(tester);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await stop(tester);
  });
}
