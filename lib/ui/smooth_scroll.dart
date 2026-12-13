import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

bool get wheelScrollsInSteps =>
    kIsWeb ||
    const {
      TargetPlatform.linux,
      TargetPlatform.macOS,
      TargetPlatform.windows,
    }.contains(defaultTargetPlatform);

/// Flutter jumps by the whole wheel step on each notch, where browsers glide.
/// Restarting a tween on every notch resets its speed and stutters, so the
/// position is pulled toward a moving target by a critically damped spring,
/// which starts gently instead of at full speed.
class SmoothScrollController extends ScrollController {
  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) => _SmoothScrollPosition(
    physics: physics,
    context: context,
    oldPosition: oldPosition,
  );
}

class _SmoothScrollPosition extends ScrollPositionWithSingleContext {
  _SmoothScrollPosition({
    required super.physics,
    required super.context,
    super.oldPosition,
  });

  static const _stiffness = 20.0;
  static const _step = 1 / 240;

  late final Ticker _ticker = context.vsync.createTicker(_tick);
  Duration _last = Duration.zero;
  double _target = 0;
  double _velocity = 0;

  bool get _gliding => activity is _WheelActivity;

  @override
  void pointerScroll(double delta) {
    if (WidgetsBinding.instance.disableAnimations) {
      return super.pointerScroll(delta);
    }
    if (delta == 0) return;
    final from = _gliding ? _target : pixels;
    final target = (from + delta).clamp(minScrollExtent, maxScrollExtent);
    if (target == pixels) return;
    _target = target;
    if (!_gliding) {
      beginActivity(_WheelActivity(this));
      _last = Duration.zero;
      _velocity = 0;
      _ticker
        ..stop()
        ..start();
    }
  }

  void _tick(Duration elapsed) {
    if (!_gliding) {
      _ticker.stop();
      return;
    }
    var seconds = min((elapsed - _last).inMicroseconds / 1e6, 0.1);
    _last = elapsed;
    var position = pixels;
    while (seconds > 0) {
      final dt = min(seconds, _step);
      final acceleration =
          _stiffness * _stiffness * (_target - position) -
          2 * _stiffness * _velocity;
      _velocity += acceleration * dt;
      position += _velocity * dt;
      seconds -= dt;
    }
    if ((_target - position).abs() < 0.5 && _velocity.abs() < 20) {
      setPixels(_target);
      _ticker.stop();
      goIdle();
      return;
    }
    setPixels(position.clamp(minScrollExtent, maxScrollExtent));
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}

class _WheelActivity extends ScrollActivity {
  _WheelActivity(super.delegate);

  @override
  bool get shouldIgnorePointer => false;

  @override
  bool get isScrolling => true;

  @override
  double get velocity => 0;
}
