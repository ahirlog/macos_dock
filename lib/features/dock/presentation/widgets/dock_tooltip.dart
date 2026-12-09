import 'package:flutter/material.dart';
import 'package:macos_dock/app/theme/dock_theme.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';

/// Label pill shown next to the hovered dock icon.
class DockTooltip extends StatelessWidget {
  const DockTooltip({
    required this.label,
    required this.visible,
    required this.slideFrom,
    super.key,
  });

  final String label;
  final bool visible;

  /// Offset (fraction of own size) the pill slides in from.
  final Offset slideFrom;

  @override
  Widget build(BuildContext context) {
    final theme = context.dockTheme;
    final duration = context.motion(Motion.fast);
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedSlide(
          offset: visible ? Offset.zero : slideFrom,
          duration: duration,
          curve: Motion.standard,
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: duration,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.tooltipColor,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: theme.shadowColor, blurRadius: 8)],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    color: theme.tooltipTextColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
