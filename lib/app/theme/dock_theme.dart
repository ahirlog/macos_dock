import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Visual tokens for the dock and other glass surfaces.
///
/// Implemented as a [ThemeExtension] so switching light/dark animates every
/// token through [lerp].
@immutable
class DockTheme extends ThemeExtension<DockTheme> {
  const DockTheme({
    required this.glassColor,
    required this.glassBorderColor,
    required this.shadowColor,
    required this.tooltipColor,
    required this.tooltipTextColor,
    required this.indicatorColor,
    required this.focusColor,
    required this.blurSigma,
    required this.radius,
  });

  static const light = DockTheme(
    glassColor: Color(0x66FFFFFF),
    glassBorderColor: Color(0x80FFFFFF),
    shadowColor: Color(0x33000000),
    tooltipColor: Color(0xE6F5F5F7),
    tooltipTextColor: Color(0xFF1D1D1F),
    indicatorColor: Color(0xCC1D1D1F),
    focusColor: Color(0xFF0A84FF),
    blurSigma: 24,
    radius: 22,
  );

  static const dark = DockTheme(
    glassColor: Color(0x4D1C1C1E),
    glassBorderColor: Color(0x33FFFFFF),
    shadowColor: Color(0x66000000),
    tooltipColor: Color(0xE62C2C2E),
    tooltipTextColor: Color(0xFFF5F5F7),
    indicatorColor: Color(0xCCF5F5F7),
    focusColor: Color(0xFF0A84FF),
    blurSigma: 28,
    radius: 22,
  );

  final Color glassColor;
  final Color glassBorderColor;
  final Color shadowColor;
  final Color tooltipColor;
  final Color tooltipTextColor;
  final Color indicatorColor;
  final Color focusColor;
  final double blurSigma;
  final double radius;

  @override
  DockTheme copyWith({
    Color? glassColor,
    Color? glassBorderColor,
    Color? shadowColor,
    Color? tooltipColor,
    Color? tooltipTextColor,
    Color? indicatorColor,
    Color? focusColor,
    double? blurSigma,
    double? radius,
  }) => DockTheme(
    glassColor: glassColor ?? this.glassColor,
    glassBorderColor: glassBorderColor ?? this.glassBorderColor,
    shadowColor: shadowColor ?? this.shadowColor,
    tooltipColor: tooltipColor ?? this.tooltipColor,
    tooltipTextColor: tooltipTextColor ?? this.tooltipTextColor,
    indicatorColor: indicatorColor ?? this.indicatorColor,
    focusColor: focusColor ?? this.focusColor,
    blurSigma: blurSigma ?? this.blurSigma,
    radius: radius ?? this.radius,
  );

  @override
  DockTheme lerp(covariant DockTheme? other, double t) {
    if (other == null) return this;
    return DockTheme(
      glassColor: Color.lerp(glassColor, other.glassColor, t)!,
      glassBorderColor: Color.lerp(
        glassBorderColor,
        other.glassBorderColor,
        t,
      )!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      tooltipColor: Color.lerp(tooltipColor, other.tooltipColor, t)!,
      tooltipTextColor: Color.lerp(
        tooltipTextColor,
        other.tooltipTextColor,
        t,
      )!,
      indicatorColor: Color.lerp(indicatorColor, other.indicatorColor, t)!,
      focusColor: Color.lerp(focusColor, other.focusColor, t)!,
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t)!,
      radius: lerpDouble(radius, other.radius, t)!,
    );
  }
}

extension DockThemeX on BuildContext {
  DockTheme get dockTheme =>
      Theme.of(this).extension<DockTheme>() ?? DockTheme.light;
}
