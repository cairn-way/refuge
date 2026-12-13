import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/services/screen_awake.dart';

/// Keeps the screen from turning off for as long as [child] is shown.
class KeepScreenOn extends ConsumerStatefulWidget {
  const KeepScreenOn({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<KeepScreenOn> createState() => _KeepScreenOnState();
}

class _KeepScreenOnState extends ConsumerState<KeepScreenOn> {
  late final ScreenAwake _screen;

  @override
  void initState() {
    super.initState();
    _screen = ref.read(screenAwakeProvider)..keep(true);
  }

  @override
  void dispose() {
    _screen.keep(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
