import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';

/// Slowly drifting gradient with soft colour blobs — gives the dock's glass
/// something to blur. Static when reduced motion is requested.
class Wallpaper extends StatefulWidget {
  const Wallpaper({super.key});

  @override
  State<Wallpaper> createState() => _WallpaperState();
}

class _WallpaperState extends State<Wallpaper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.wallpaperCycle,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return RepaintBoundary(
      child: CustomPaint(
        painter: _WallpaperPainter(
          progress: _controller,
          palette: dark
              ? _WallpaperPainter.darkPalette
              : _WallpaperPainter.lightPalette,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _WallpaperPainter extends CustomPainter {
  _WallpaperPainter({required this.progress, required this.palette})
    : super(repaint: progress);

  static const lightPalette = [
    Color(0xFF8EC5FC),
    Color(0xFFE0C3FC),
    Color(0xFFFF9A8B),
    Color(0xFFFFD86F),
    Color(0xFF7DE2D1),
  ];

  static const darkPalette = [
    Color(0xFF0F2027),
    Color(0xFF2C5364),
    Color(0xFF6A3093),
    Color(0xFFB24592),
    Color(0xFF1A2980),
  ];

  final Animation<double> progress;
  final List<Color> palette;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value * 2 * math.pi;
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment(math.cos(t) * 0.6 - 0.4, -1),
          end: Alignment(math.sin(t) * 0.6 + 0.4, 1),
          colors: [palette[0], palette[1]],
        ).createShader(rect),
    );

    final shortest = size.shortestSide;
    for (var i = 2; i < palette.length; i++) {
      final phase = t + i * 1.7;
      final centre = Offset(
        size.width * (0.5 + 0.35 * math.cos(phase * (i.isEven ? 1 : -1))),
        size.height * (0.5 + 0.3 * math.sin(phase * 0.8)),
      );
      canvas.drawCircle(
        centre,
        shortest * (0.28 + 0.06 * math.sin(phase)),
        Paint()
          ..color = palette[i].withValues(alpha: 0.65)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, shortest * 0.12),
      );
    }
  }

  @override
  bool shouldRepaint(_WallpaperPainter oldDelegate) =>
      oldDelegate.palette != palette || oldDelegate.progress != progress;
}
