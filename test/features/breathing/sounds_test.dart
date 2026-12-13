import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/sounds.dart';
import 'package:refuge/services/sound_player.dart';

import '../../helpers.dart';

class FakeLoopPlayer implements LoopPlayer {
  final calls = <String>[];

  @override
  Future<void> play(String asset, double volume) async =>
      calls.add('play $asset');

  @override
  Future<void> setVolume(double volume) async => calls.add('volume');

  @override
  Future<void> pause() async => calls.add('pause');

  @override
  Future<void> resume() async => calls.add('resume');

  @override
  Future<void> stop() async => calls.add('stop');

  @override
  Future<void> dispose() async {}
}

class FakeBackground implements BackgroundPlayback {
  final calls = <String>[];
  void Function(PlaybackRequest request)? request;

  @override
  Future<void> start(PlaybackNotice notice) async =>
      calls.add('start ${notice.title} / ${notice.text} / ${notice.stopLabel}');

  @override
  Future<void> stop() async => calls.add('stop');

  @override
  void onRequest(void Function(PlaybackRequest request)? handle) =>
      request = handle;
}

Future<(FakeLoopPlayer, FakeBackground)> openSounds(WidgetTester tester) async {
  useTallView(tester);
  final player = FakeLoopPlayer();
  final background = FakeBackground();
  await tester.pumpWidget(
    testApp(
      testDatabase(),
      overrides: [
        loopPlayerProvider.overrideWithValue(player),
        backgroundPlaybackProvider.overrideWithValue(background),
      ],
    ),
  );
  await tester.pumpAndSettle();
  return (player, background);
}

final waves = find.widgetWithText(FilterChip, 'Vagues');
final rain = find.widgetWithText(FilterChip, 'Pluie');

void main() {
  test('every ambient sound ships as an asset', () {
    for (final sound in ambientSounds) {
      expect(File('assets/${sound.asset}').existsSync(), isTrue);
    }
  });

  testWidgets('a sound plays in a loop, with a timer, and stops', (
    tester,
  ) async {
    useTallView(tester);
    final player = FakeLoopPlayer();
    await tester.pumpWidget(
      testApp(
        testDatabase(),
        overrides: [loopPlayerProvider.overrideWithValue(player)],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, 'Vagues'));
    await tester.pumpAndSettle();
    expect(player.calls, ['play sounds/waves.ogg']);

    await tester.tap(find.widgetWithText(ChoiceChip, '15 min'));
    await tester.pumpAndSettle();
    expect(find.textContaining("S'arrête à"), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Vagues'));
    await tester.pumpAndSettle();
    expect(player.calls.last, 'stop');
    expect(find.textContaining("S'arrête à"), findsNothing);
  });

  testWidgets('a playing sound is announced for as long as it plays', (
    tester,
  ) async {
    final (_, background) = await openSounds(tester);

    await tester.tap(waves);
    await tester.pumpAndSettle();
    expect(background.calls, ["start Sons d'ambiance / Vagues / Arrêter"]);

    await tester.tap(rain);
    await tester.pumpAndSettle();
    expect(background.calls.last, "start Sons d'ambiance / Pluie / Arrêter");

    await tester.tap(rain);
    await tester.pumpAndSettle();
    expect(background.calls.last, 'stop');
  });

  testWidgets('the timer running out stops the sound and its announcement', (
    tester,
  ) async {
    final (player, background) = await openSounds(tester);
    await tester.tap(waves);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, '15 min'));
    await tester.pumpAndSettle();

    await tester.pump(const Duration(minutes: 14, seconds: 55));
    expect(player.calls.last, 'volume');
    expect(background.calls.last, startsWith('start'));

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(player.calls.last, 'stop');
    expect(background.calls.last, 'stop');
    expect(tester.widget<FilterChip>(waves).selected, isFalse);
  });

  testWidgets('stopping from the notification stops the sound in the app', (
    tester,
  ) async {
    final (player, background) = await openSounds(tester);
    await tester.tap(waves);
    await tester.pumpAndSettle();
    expect(tester.widget<FilterChip>(waves).selected, isTrue);

    background.request!(PlaybackRequest.stop);
    await tester.pumpAndSettle();

    expect(player.calls.last, 'stop');
    expect(background.calls.last, 'stop');
    expect(tester.widget<FilterChip>(waves).selected, isFalse);
  });

  testWidgets('a call pauses the sound and gives it back', (tester) async {
    final (player, background) = await openSounds(tester);
    await tester.tap(waves);
    await tester.pumpAndSettle();

    background.request!(PlaybackRequest.pause);
    await tester.pumpAndSettle();
    expect(player.calls.last, 'pause');
    expect(tester.widget<FilterChip>(waves).selected, isTrue);

    background.request!(PlaybackRequest.resume);
    await tester.pumpAndSettle();
    expect(player.calls.last, 'resume');
  });

  testWidgets('a sound stopped during a call does not come back', (
    tester,
  ) async {
    final (player, background) = await openSounds(tester);
    await tester.tap(waves);
    await tester.pumpAndSettle();
    background.request!(PlaybackRequest.pause);
    await tester.tap(waves);
    await tester.pumpAndSettle();

    background.request!(PlaybackRequest.resume);
    await tester.pumpAndSettle();

    expect(player.calls.last, 'stop');
  });

  group('on Android', () {
    const channel = MethodChannel('io.github.cairn_way.refuge/playback');
    const notice = (title: 'Ambient sounds', text: 'Rain', stopLabel: 'Stop');

    testWidgets('the service is given what its notification says', (
      tester,
    ) async {
      final calls = <MethodCall>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final background = AndroidBackgroundPlayback();

      await background.start(notice);
      await background.stop();

      expect(calls.first.method, 'start');
      expect(calls.first.arguments, {
        'title': 'Ambient sounds',
        'text': 'Rain',
        'stopLabel': 'Stop',
      });
      expect(calls.last.method, 'stop');
    });

    testWidgets('a refused service does not stop the sound from playing', (
      tester,
    ) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(
        channel,
        (_) => throw PlatformException(code: 'refused'),
      );
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      await AndroidBackgroundPlayback().start(notice);
    });

    testWidgets('what the service asks reaches the app', (tester) async {
      final requests = <PlaybackRequest>[];
      final background = AndroidBackgroundPlayback()..onRequest(requests.add);
      addTearDown(() => background.onRequest(null));

      for (final method in ['pause', 'resume', 'stop', 'unknown']) {
        await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          channel.name,
          channel.codec.encodeMethodCall(MethodCall(method)),
          (_) {},
        );
      }

      expect(requests, PlaybackRequest.values);
    });
  });
}
