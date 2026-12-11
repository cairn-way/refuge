import 'dart:io';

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
  Future<void> stop() async => calls.add('stop');

  @override
  Future<void> dispose() async {}
}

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
}
