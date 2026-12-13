import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

abstract interface class ScreenAwake {
  Future<void> keep(bool on);
}

class WakelockScreenAwake implements ScreenAwake {
  WakelockScreenAwake({Future<void> Function(bool on)? toggle})
    : _toggle = toggle ?? _wakelock;

  final Future<void> Function(bool on) _toggle;
  var _holders = 0;

  /// Counts its callers: the crisis plan can open over a running exercise,
  /// and closing one must not let the screen go off under the other.
  @override
  Future<void> keep(bool on) async {
    final was = _holders > 0;
    _holders += on ? 1 : -1;
    if ((_holders > 0) == was) return;
    try {
      await _toggle(!was);
    } catch (_) {
      // Not every desktop has a service to ask, and an exercise goes on
      // whether the screen stays lit or not.
    }
  }
}

Future<void> _wakelock(bool on) => WakelockPlus.toggle(enable: on);

final screenAwakeProvider = Provider<ScreenAwake>((_) => WakelockScreenAwake());
