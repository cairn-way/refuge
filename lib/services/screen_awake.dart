import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

abstract interface class ScreenAwake {
  Future<void> keep(bool on);
}

class WakelockScreenAwake implements ScreenAwake {
  const WakelockScreenAwake();

  @override
  Future<void> keep(bool on) async {
    try {
      await WakelockPlus.toggle(enable: on);
    } catch (_) {
      // Not every desktop has a service to ask, and an exercise goes on
      // whether the screen stays lit or not.
    }
  }
}

final screenAwakeProvider = Provider<ScreenAwake>(
  (_) => const WakelockScreenAwake(),
);
