import 'package:flutter/material.dart';
import 'package:macos_dock/app/theme/dock_theme.dart';

abstract final class AppTheme {
  static const _seed = Color(0xFF0A84FF);

  static ThemeData get light => _build(Brightness.light, DockTheme.light);

  static ThemeData get dark => _build(Brightness.dark, DockTheme.dark);

  static ThemeData _build(Brightness brightness, DockTheme dock) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: scheme,
      brightness: brightness,
      extensions: [dock],
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        width: 360,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      sliderTheme: const SliderThemeData(
        showValueIndicator: ShowValueIndicator.onDrag,
      ),
    );
  }
}
