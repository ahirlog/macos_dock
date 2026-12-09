import 'package:flutter_test/flutter_test.dart';
import 'package:macos_dock/core/utils/magnification.dart';

void main() {
  group('Magnification.scaleFor', () {
    double scale(double d) =>
        Magnification.scaleFor(distance: d, range: 100, maxScale: 2);

    test('is maxScale directly under the pointer', () {
      expect(scale(0), 2);
    });

    test('is 1 at and beyond the range', () {
      expect(scale(100), closeTo(1, 1e-9));
      expect(scale(250), 1);
      expect(scale(-250), 1);
    });

    test('is symmetric and decreases monotonically', () {
      expect(scale(-40), closeTo(scale(40), 1e-9));
      var previous = scale(0);
      for (var d = 5.0; d <= 100; d += 5) {
        final current = scale(d);
        expect(current, lessThanOrEqualTo(previous));
        previous = current;
      }
    });
  });

  group('Magnification.scalesFor', () {
    test('returns all 1 without a pointer', () {
      expect(
        Magnification.scalesFor(
          count: 4,
          slotExtent: 50,
          pointer: null,
          maxScale: 2,
        ),
        [1, 1, 1, 1],
      );
    });

    test('peaks at the slot under the pointer', () {
      // Slot centres relative to the middle: -50, 0, 50.
      final scales = Magnification.scalesFor(
        count: 3,
        slotExtent: 50,
        pointer: 50,
        maxScale: 2,
      );
      expect(scales[2], 2);
      expect(scales[1], greaterThan(scales[0]));
    });

    test('intensity blends the effect', () {
      final scales = Magnification.scalesFor(
        count: 1,
        slotExtent: 50,
        pointer: 0,
        maxScale: 2,
        intensity: 0.5,
      );
      expect(scales.single, 1.5);
    });
  });
}
