import 'package:flutter/material.dart';
import 'package:macos_dock/app/theme/dock_theme.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';

/// Small dot under an app that is running.
class RunningIndicator extends StatelessWidget {
  const RunningIndicator({required this.visible, super.key});

  static const double size = 4;

  final bool visible;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: visible ? 1 : 0,
      duration: context.motion(Motion.medium),
      curve: Motion.spring,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: context.dockTheme.indicatorColor,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
