import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/services/screen_awake.dart';

/// Keeps the screen from turning off for as long as [child] is shown. With an
/// [idleLimit], the screen is let go once that long has passed without a
/// touch, so that a phone left on the page ends up locking itself.
class KeepScreenOn extends ConsumerStatefulWidget {
  const KeepScreenOn({super.key, this.idleLimit, required this.child});

  final Duration? idleLimit;
  final Widget child;

  @override
  ConsumerState<KeepScreenOn> createState() => _KeepScreenOnState();
}

class _KeepScreenOnState extends ConsumerState<KeepScreenOn> {
  late final ScreenAwake _screen;
  Timer? _idle;
  var _held = false;

  @override
  void initState() {
    super.initState();
    _screen = ref.read(screenAwakeProvider);
    _hold();
  }

  void _hold() {
    if (!_held) {
      _held = true;
      _screen.keep(true);
    }
    final limit = widget.idleLimit;
    if (limit != null) {
      _idle?.cancel();
      _idle = Timer(limit, _release);
    }
  }

  void _release() {
    if (!_held) return;
    _held = false;
    _screen.keep(false);
  }

  @override
  void dispose() {
    _idle?.cancel();
    _release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.idleLimit == null
      ? widget.child
      : Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => _hold(),
          child: widget.child,
        );
}
