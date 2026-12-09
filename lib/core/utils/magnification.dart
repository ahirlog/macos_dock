import 'dart:math' as math;

/// Pure maths for the dock's fish-eye magnification.
abstract final class Magnification {
  /// Scale for an icon whose centre is [distance] logical pixels away from
  /// the pointer.
  ///
  /// Uses a squared-cosine falloff: [maxScale] directly under the pointer,
  /// easing smoothly to `1.0` at [range] and beyond.
  static double scaleFor({
    required double distance,
    required double range,
    required double maxScale,
  }) {
    assert(range > 0, 'range must be positive');
    final t = (distance.abs() / range).clamp(0.0, 1.0);
    final falloff = math.pow(math.cos(t * math.pi / 2), 2).toDouble();
    return 1 + (maxScale - 1) * falloff;
  }

  /// Scales for [count] slots of [slotExtent] laid out around a centre, given
  /// a pointer offset from that centre. Returns all `1.0` when [pointer] is
  /// `null`. [intensity] (0–1) blends the effect in and out.
  static List<double> scalesFor({
    required int count,
    required double slotExtent,
    required double? pointer,
    required double maxScale,
    double intensity = 1,
    double? range,
  }) {
    if (pointer == null || intensity <= 0) {
      return List<double>.filled(count, 1);
    }
    final effectiveRange = range ?? slotExtent * 3;
    final mid = (count - 1) / 2;
    return List<double>.generate(count, (i) {
      final centre = (i - mid) * slotExtent;
      final raw = scaleFor(
        distance: pointer - centre,
        range: effectiveRange,
        maxScale: maxScale,
      );
      return 1 + (raw - 1) * intensity.clamp(0.0, 1.0);
    });
  }
}
