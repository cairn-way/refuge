import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/services/screen_awake.dart';

void main() {
  test('the screen is let go once every caller has let it go', () async {
    final toggles = <bool>[];
    final screen = WakelockScreenAwake(toggle: (on) async => toggles.add(on));

    await screen.keep(true);
    await screen.keep(true);
    await screen.keep(false);
    expect(toggles, [true]);

    await screen.keep(false);
    expect(toggles, [true, false]);
  });

  test('a platform that cannot keep the screen on is not an error', () async {
    final screen = WakelockScreenAwake(
      toggle: (_) => throw StateError('no service'),
    );
    await screen.keep(true);
    await screen.keep(false);
  });
}
