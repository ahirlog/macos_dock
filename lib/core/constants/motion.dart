import 'package:flutter/animation.dart';

/// Central place for every duration and curve used by the UI.
abstract final class Motion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 350);

  /// Hover in/out of the magnification effect.
  static const Duration magnify = Duration(milliseconds: 180);

  /// Full launch-bounce sequence.
  static const Duration bounce = Duration(milliseconds: 1100);

  /// Removal "poof" effect.
  static const Duration poof = Duration(milliseconds: 450);

  /// Delay before an auto-hidden dock slides away.
  static const Duration autoHideDelay = Duration(milliseconds: 400);

  /// One full wallpaper colour cycle.
  static const Duration wallpaperCycle = Duration(seconds: 24);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeInOutCubicEmphasized;
  static const Curve spring = Curves.easeOutBack;
}
