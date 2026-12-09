import 'package:flutter/material.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/domain/dock_icon_registry.dart';

/// The rounded-square artwork of a dock app.
class AppIconTile extends StatelessWidget {
  const AppIconTile({
    required this.app,
    required this.size,
    this.focusColor,
    super.key,
  });

  final DockApp app;
  final double size;

  /// When non-null, a focus ring of this colour is drawn.
  final Color? focusColor;

  @override
  Widget build(BuildContext context) {
    if (size <= 0.5) return const SizedBox.shrink();

    final base = Color(app.colorValue);
    final hsl = HSLColor.fromColor(base);
    final highlight = hsl
        .withLightness((hsl.lightness + 0.16).clamp(0.0, 1.0))
        .toColor();
    final glyphColor = base.computeLuminance() > 0.55
        ? const Color(0xFF3A3A3C)
        : Colors.white;

    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [highlight, base],
          ),
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(size * 0.5),
            side: focusColor != null
                ? BorderSide(color: focusColor!, width: 2.5)
                : BorderSide(
                    color: Colors.white.withValues(alpha: 0.28),
                    width: 0.5,
                  ),
          ),
          shadows: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.22),
              blurRadius: size * 0.12,
              offset: Offset(0, size * 0.05),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            DockIconRegistry.resolve(app.iconKey),
            size: size * 0.54,
            color: glyphColor,
          ),
        ),
      ),
    );
  }
}
