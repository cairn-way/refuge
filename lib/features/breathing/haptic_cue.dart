import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

bool get deviceVibrates =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Pulses that tell the phases of an exercise apart without the screen: one
/// to start an effort (breathe in, tense), two to let go.
class HapticCue {
  static const _gap = Duration(milliseconds: 300);

  Timer? _second;

  void once() {
    _second?.cancel();
    // On Android this is the strongest effect that needs no permission. It
    // follows the touch feedback setting of the phone.
    HapticFeedback.vibrate();
  }

  void twice() {
    once();
    _second = Timer(_gap, HapticFeedback.vibrate);
  }

  void dispose() => _second?.cancel();
}
