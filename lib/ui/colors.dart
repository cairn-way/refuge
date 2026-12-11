import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const seed = Color(0xFF3F6E8C);

  /// Darker than [seed] so titles stay readable on white paper.
  static const print = Color(0xFF2E5268);

  static const goodDay = Color(0xFF5E9E6E);
  static const hardDay = Color(0xFFD9A441);

  /// The crisis plan stays dark whatever the theme: less light, less load.
  static const nightBackground = Color(0xFF101418);
  static const nightText = Color(0xFFE2E6EA);
  static const nightMuted = Color(0xFF9AA4AE);
}
