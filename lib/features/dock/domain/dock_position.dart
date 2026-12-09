import 'package:flutter/widgets.dart';

/// Screen edge the dock is attached to.
enum DockPosition {
  bottom('Bottom'),
  left('Left'),
  right('Right');

  DockPosition(this.label);

  final String label;

  bool get isVertical => this != DockPosition.bottom;

  Axis get axis => isVertical ? Axis.vertical : Axis.horizontal;

  Alignment get alignment => switch (this) {
    DockPosition.bottom => Alignment.bottomCenter,
    DockPosition.left => Alignment.centerLeft,
    DockPosition.right => Alignment.centerRight,
  };

  /// Unit direction icons grow / bounce towards (away from the screen edge).
  Offset get outward => switch (this) {
    DockPosition.bottom => const Offset(0, -1),
    DockPosition.left => const Offset(1, 0),
    DockPosition.right => const Offset(-1, 0),
  };
}
