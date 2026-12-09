import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';

/// Plays a short "poof" cloud at [globalCenter] in the nearest [Overlay].
void showPoof(BuildContext context, Offset globalCenter, {Color? color}) {
  if (context.reduceMotion) return;
  final overlay = Overlay.maybeOf(context);
  if (overlay == null) return;
  final overlayBox = overlay.context.findRenderObject() as RenderBox?;
  final centre = overlayBox?.globalToLocal(globalCenter) ?? globalCenter;

  const extent = PoofEffect.extent;
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => Positioned(
      left: centre.dx - extent / 2,
      top: centre.dy - extent / 2,
      width: extent,
      height: extent,
      child: IgnorePointer(
        child: PoofEffect(color: color, onCompleted: entry.remove),
      ),
    ),
  );
  overlay.insert(entry);
}

/// Expanding puffs plus a particle burst that fade out.
class PoofEffect extends StatefulWidget {
  const PoofEffect({required this.onCompleted, this.color, super.key});

  static const double extent = 140;

  final VoidCallback onCompleted;
  final Color? color;

  @override
  State<PoofEffect> createState() => _PoofEffectState();
}

class _PoofEffectState extends State<PoofEffect>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: Motion.poof)
        ..addStatusListener((status) {
          if (status.isCompleted) widget.onCompleted();
        })
        ..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _PoofPainter(
        progress: CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        tint: widget.color ?? Colors.white,
      ),
    );
  }
}

class _PoofPainter extends CustomPainter {
  _PoofPainter({required this.progress, required this.tint})
    : super(repaint: progress);

  final Animation<double> progress;
  final Color tint;

  static const List<(Offset, double)> _puffs = [
    (Offset.zero, 1.0),
    (Offset(-16, -8), 0.75),
    (Offset(16, -6), 0.8),
    (Offset(-6, 14), 0.7),
    (Offset(10, 12), 0.65),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    final centre = size.center(Offset.zero);
    final fade = (1 - t).clamp(0.0, 1.0);
    final cloud = Color.lerp(Colors.white, tint, 0.25)!;

    final puffPaint = Paint()
      ..color = cloud.withValues(alpha: 0.85 * fade)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    for (final (offset, weight) in _puffs) {
      final radius = (10 + 26 * t) * weight;
      canvas.drawCircle(centre + offset * (0.6 + t), radius, puffPaint);
    }

    final particlePaint = Paint()..color = tint.withValues(alpha: fade);
    const count = 12;
    for (var i = 0; i < count; i++) {
      final angle = (i / count) * 2 * math.pi + (i.isEven ? 0 : 0.26);
      final distance = 14 + 52 * t * (i.isEven ? 1 : 0.8);
      final position =
          centre + Offset(math.cos(angle), math.sin(angle)) * distance;
      canvas.drawCircle(position, 3.5 * fade, particlePaint);
    }
  }

  @override
  bool shouldRepaint(_PoofPainter oldDelegate) =>
      oldDelegate.tint != tint || oldDelegate.progress != progress;
}
