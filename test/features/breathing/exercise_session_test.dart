import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/database.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/services/screen_awake.dart';
import 'package:refuge/services/voice_player.dart';

import '../../helpers.dart';

class FakeVoice implements VoicePlayer {
  final said = <String>[];
  Completer<void>? _saying;

  /// Lines wait to be finished by [finish], like a voice still talking.
  bool holds = false;

  @override
  Future<void> say(String asset) {
    said.add(asset.split('/').last.replaceAll('.ogg', ''));
    _saying?.complete();
    final saying = _saying = Completer<void>();
    if (!holds) finish();
    return saying.future;
  }

  void finish() {
    final saying = _saying;
    _saying = null;
    if (saying != null && !saying.isCompleted) saying.complete();
  }

  @override
  Future<void> stop() async => finish();

  @override
  Future<void> dispose() async {}
}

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
final vibrationSwitch = find.widgetWithText(
  SwitchListTile,
  'Vibrate at each change',
);
final voiceSwitch = find.widgetWithText(SwitchListTile, 'Spoken guidance');

Future<void> openExercise(
  WidgetTester tester,
  AppDatabase db, {
  required bool relaxation,
  ScreenAwake? screen,
  VoicePlayer? voice,
}) async {
  useTallView(tester);
  await tester.pumpWidget(
    testApp(
      db,
      locale: const Locale('en'),
      overrides: [
        screenAwakeProvider.overrideWithValue(screen ?? FakeScreen()),
        voicePlayerProvider.overrideWithValue(voice ?? FakeVoice()),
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
    await tester.tap(vibrationSwitch);
    await tester.pumpAndSettle();
    expect(
      await db.setting('breathing_preferences'),
      '{"view":"circle","vibrate":false,"voice":false}',
    );

    await begin(tester);
    await tester.tap(find.text('Wave'));
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Breathe out slowly'), findsOneWidget);
    expect(pulses, isEmpty);
    expect(
      await db.setting('breathing_preferences'),
      '{"view":"wave","vibrate":false,"voice":false}',
    );
    await stop(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(start.last);
    await tester.pumpAndSettle();
    expect(find.textContaining('One pulse to tense'), findsOneWidget);
    expect(tester.widget<SwitchListTile>(vibrationSwitch).value, false);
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
    final shown = vibrationSwitch.evaluate().isNotEmpty;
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

  Future<FakeVoice> turnVoiceOn(
    WidgetTester tester,
    AppDatabase db, {
    required bool relaxation,
  }) async {
    final voice = FakeVoice()..holds = true;
    await openExercise(tester, db, relaxation: relaxation, voice: voice);
    await tester.tap(voiceSwitch);
    await tester.pumpAndSettle();
    return voice;
  }

  testWidgets('the voice is off until it is turned on', (tester) async {
    final voice = FakeVoice();
    await openExercise(tester, testDatabase(), relaxation: false, voice: voice);
    expect(tester.widget<SwitchListTile>(voiceSwitch).value, isFalse);
    await begin(tester);
    await tester.pump(const Duration(seconds: 6));
    expect(voice.said, isEmpty);
    await stop(tester);
  });

  testWidgets('the voice explains breathing, then says each phase', (
    tester,
  ) async {
    final db = testDatabase();
    final voice = await turnVoiceOn(tester, db, relaxation: false);
    expect(
      await db.setting('breathing_preferences'),
      '{"view":"circle","vibrate":true,"voice":true}',
    );

    await begin(tester);
    expect(find.text('Listen to the instructions'), findsOneWidget);
    expect(voice.said, ['intro_slow_breathing']);
    await tester.pump(const Duration(seconds: 20));
    expect(find.text('Breathe in'), findsNothing);

    voice.finish();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Breathe in'), findsOneWidget);
    expect(voice.said.last, 'breathe_in');

    await tester.pump(const Duration(seconds: 5));
    expect(voice.said.last, 'breathe_out');
    await tester.pump(const Duration(seconds: 5));
    expect(voice.said.last, 'breathe_in');

    await tester.pump(const Duration(minutes: 5));
    await tester.pumpAndSettle();
    expect(voice.said.last, 'done');
    expect(find.text('Save'), findsOneWidget);
  });

  testWidgets('the instructions can be skipped', (tester) async {
    final voice = await turnVoiceOn(tester, testDatabase(), relaxation: false);
    await begin(tester);
    await tester.tap(find.text('Skip the instructions'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Breathe in'), findsOneWidget);
    expect(voice.said, ['intro_slow_breathing', 'breathe_in']);
    await stop(tester);
    expect(voice.said.last, 'breathe_in');
  });

  testWidgets('the voice names each muscle group before it is tensed', (
    tester,
  ) async {
    final voice = await turnVoiceOn(tester, testDatabase(), relaxation: true);
    await begin(tester);
    expect(voice.said, ['intro_progressive_relaxation']);
    voice.finish();
    await tester.pump();
    expect(voice.said, ['intro_progressive_relaxation', 'tense_hands']);
    voice.finish();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Tense'), findsOneWidget);
    expect(voice.said.last, 'tense');

    await tester.pump(const Duration(seconds: 8));
    expect(voice.said.last, 'release');
    await tester.pump(const Duration(seconds: 18));
    expect(voice.said.last, 'release');
    await tester.pump(const Duration(seconds: 3));
    expect(voice.said.last, 'tense_upper_arms');
    await tester.pump(const Duration(seconds: 9));
    expect(voice.said.last, 'tense');
    expect(
      voice.said.where((line) => line == 'tense_upper_arms'),
      hasLength(1),
    );

    await stop(tester);
  });
}
