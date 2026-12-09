import 'package:flutter/widgets.dart';

extension ReducedMotion on BuildContext {
  /// Whether the platform asked for animations to be reduced or disabled.
  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;

  /// Returns [duration], or [Duration.zero] when motion is reduced.
  Duration motion(Duration duration) => reduceMotion ? Duration.zero : duration;
}
