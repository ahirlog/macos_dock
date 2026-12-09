import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:macos_dock/app/theme/dock_theme.dart';

/// Frosted-glass surface: blurs whatever is painted behind it.
class DockGlass extends StatelessWidget {
  const DockGlass({super.key, this.child, this.radius});

  final Widget? child;

  /// Corner radius; defaults to [DockTheme.radius].
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final theme = context.dockTheme;
    final borderRadius = BorderRadius.circular(radius ?? theme.radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor,
            blurRadius: 30,
            spreadRadius: -4,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: theme.blurSigma,
            sigmaY: theme.blurSigma,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.glassColor,
              borderRadius: borderRadius,
              border: Border.all(color: theme.glassBorderColor, width: 0.6),
            ),
            child: child ?? const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}
