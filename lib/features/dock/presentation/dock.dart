import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/magnification.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';
import 'package:macos_dock/features/dock/application/dock_controller.dart';
import 'package:macos_dock/features/dock/application/dock_drag_controller.dart';
import 'package:macos_dock/features/dock/application/dock_settings_controller.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/domain/dock_position.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_glass.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_icon.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_tooltip.dart';
import 'package:macos_dock/features/dock/presentation/widgets/poof_effect.dart';
import 'package:macos_dock/features/dock/presentation/widgets/running_indicator.dart';

/// Layout measurements derived from the icon size.
@immutable
class DockMetrics {
  const DockMetrics(this.iconSize);

  final double iconSize;

  /// Space between neighbouring icons.
  double get spacing => iconSize * 0.14;

  /// Main-axis extent of one un-magnified slot.
  double get slot => iconSize + spacing;

  /// Padding at both ends of the dock.
  double get mainPadding => iconSize * 0.16;

  /// Padding between the icons and the dock's outer side.
  double get outerPadding => iconSize * 0.14;

  /// Padding between the icons and the screen edge (holds the indicator).
  double get edgePadding => math.max(10, iconSize * 0.22);

  /// Thickness of the glass background.
  double get thickness => outerPadding + iconSize + edgePadding;

  /// How far outside the dock a drag must go before release removes it.
  double get removeThreshold => iconSize * 1.1;
}

/// The macOS-style dock: glass shelf, fish-eye magnification, tooltips,
/// launch bounce, drag-to-reorder, drag-out-to-remove with undo and
/// optional auto-hide.
///
/// Fills its parent and aligns itself to the configured screen edge.
class Dock extends ConsumerStatefulWidget {
  const Dock({super.key});

  @override
  ConsumerState<Dock> createState() => _DockState();
}

class _DockState extends ConsumerState<Dock>
    with SingleTickerProviderStateMixin {
  final GlobalKey<State<StatefulWidget>> _bodyKey = GlobalKey();
  final GlobalKey<State<StatefulWidget>> _flexKey = GlobalKey();

  /// 0 → no magnification, 1 → full effect. Eases in/out on hover.
  late final AnimationController _magnify = AnimationController(
    vsync: this,
    duration: Motion.magnify,
  );

  /// Pointer offset from the dock centre along the main axis.
  double? _pointer;
  bool _hovering = false;
  bool _revealed = true;
  Timer? _hideTimer;

  @override
  void dispose() {
    _hideTimer?.cancel();
    _magnify.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Hover / magnification / auto-hide
  // ---------------------------------------------------------------------------

  void _onEnter(PointerEnterEvent event) {
    _hideTimer?.cancel();
    setState(() {
      _hovering = true;
      _revealed = true;
    });
  }

  void _onHover(PointerHoverEvent event, Axis axis) {
    if (ref.read(dockDragControllerProvider).isDragging) return;
    final size = _bodyKey.currentContext?.size;
    if (size == null) return;
    final pointer = axis == Axis.horizontal
        ? event.localPosition.dx - size.width / 2
        : event.localPosition.dy - size.height / 2;
    setState(() => _pointer = pointer);
    if (context.reduceMotion) {
      _magnify.value = 1;
    } else if (_magnify.status != AnimationStatus.forward) {
      _magnify.forward();
    }
  }

  void _onExit(PointerExitEvent event) {
    setState(() => _hovering = false);
    if (context.reduceMotion) {
      _magnify.value = 0;
    } else {
      _magnify.reverse();
    }
    _scheduleHide();
  }

  void _reveal() {
    _hideTimer?.cancel();
    if (!_revealed) setState(() => _revealed = true);
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    if (!ref.read(dockSettingsControllerProvider).autoHide) return;
    _hideTimer = Timer(Motion.autoHideDelay, () {
      if (!mounted || _hovering) return;
      if (ref.read(dockDragControllerProvider).isDragging) return;
      setState(() => _revealed = false);
    });
  }

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  void _launch(DockApp app) {
    ref.read(dockControllerProvider.notifier).launch(app.id);
    ref.read(activeAppProvider.notifier).activate(app.label);
  }

  void _quit(DockApp app) {
    ref.read(dockControllerProvider.notifier).quit(app.id);
    final active = ref.read(activeAppProvider);
    if (active == app.label) {
      ref.read(activeAppProvider.notifier).activate(null);
    }
  }

  void _move(DockApp app, int delta) {
    final apps = ref.read(dockControllerProvider);
    final index = apps.indexWhere((a) => a.id == app.id);
    ref.read(dockControllerProvider.notifier).reorder(app.id, index + delta);
  }

  void _remove(DockApp app, {Offset? poofAt}) {
    // Captured up-front: Undo may fire after this widget is gone.
    final controller = ref.read(dockControllerProvider.notifier);
    final removed = controller.remove(app.id);
    if (removed == null) return;
    if (ref.read(activeAppProvider) == app.label) {
      ref.read(activeAppProvider.notifier).activate(null);
    }
    if (poofAt != null) showPoof(context, poofAt, color: Color(app.colorValue));
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed ${app.label} from the Dock'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.restore(removed),
          ),
        ),
      );
  }

  // ---------------------------------------------------------------------------
  // Drag & drop
  // ---------------------------------------------------------------------------

  void _onDragStarted(DockApp app, int index) {
    _hideTimer?.cancel();
    ref.read(dockDragControllerProvider.notifier).start(app.id, index);
    _magnify.value = 0;
    setState(() => _pointer = null);
  }

  void _onDragUpdate(Offset globalPosition, DockMetrics metrics) {
    final box = _bodyKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    ref
        .read(dockDragControllerProvider.notifier)
        .setWillRemove(
          value: !rect
              .inflate(metrics.removeThreshold)
              .contains(globalPosition),
        );
  }

  void _onDragEnd(DockApp app, DraggableDetails details) {
    final drag = ref.read(dockDragControllerProvider);
    if (!details.wasAccepted && drag.willRemove) {
      _remove(app, poofAt: details.offset);
    }
    ref.read(dockDragControllerProvider.notifier).end();
    if (!_hovering) _scheduleHide();
  }

  /// Insertion index (among the apps other than the dragged one) for a
  /// pointer at [globalPosition].
  int? _insertionIndexFor(
    Offset globalPosition,
    DockMetrics metrics,
    Axis axis,
    int otherCount,
  ) {
    final box = _flexKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    final local = box.globalToLocal(globalPosition);
    final main = axis == Axis.horizontal ? local.dx : local.dy;
    return (main / metrics.slot).floor().clamp(0, otherCount);
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final apps = ref.watch(dockControllerProvider);
    final settings = ref.watch(dockSettingsControllerProvider);
    final drag = ref.watch(dockDragControllerProvider);
    final position = settings.position;
    final axis = position.axis;
    final metrics = DockMetrics(settings.iconSize);

    ref.listen(dockSettingsControllerProvider.select((s) => s.autoHide), (
      _,
      autoHide,
    ) {
      autoHide ? _scheduleHide() : _reveal();
    });

    final visible = !settings.autoHide || _revealed || drag.isDragging;

    final body = MouseRegion(
      onEnter: _onEnter,
      onHover: (event) => _onHover(event, axis),
      onExit: _onExit,
      child: DragTarget<String>(
        onWillAcceptWithDetails: (details) =>
            apps.any((a) => a.id == details.data),
        onMove: (details) {
          final index = _insertionIndexFor(
            details.offset,
            metrics,
            axis,
            apps.length - 1,
          );
          ref.read(dockDragControllerProvider.notifier).hover(index);
        },
        onLeave: (_) =>
            ref.read(dockDragControllerProvider.notifier).hover(null),
        onAcceptWithDetails: (details) {
          final index =
              _insertionIndexFor(
                details.offset,
                metrics,
                axis,
                apps.length - 1,
              ) ??
              ref.read(dockDragControllerProvider).targetIndex;
          if (index != null) {
            ref
                .read(dockControllerProvider.notifier)
                .reorder(details.data, index);
          }
        },
        builder: (context, _, _) => AnimatedBuilder(
          animation: _magnify,
          builder: (context, _) => _buildShelf(
            apps: apps,
            drag: drag,
            metrics: metrics,
            position: position,
            maxScale: settings.magnifyEnabled ? settings.magnification : 1,
          ),
        ),
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        if (settings.autoHide)
          _EdgeSensor(position: position, onReveal: _reveal),
        Align(
          alignment: position.alignment,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: AnimatedSlide(
              offset: visible ? Offset.zero : position.outward * -1.4,
              duration: context.motion(Motion.slow),
              curve: Motion.emphasized,
              child: FocusTraversalGroup(
                child: KeyedSubtree(key: _bodyKey, child: body),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShelf({
    required List<DockApp> apps,
    required DockDragState drag,
    required DockMetrics metrics,
    required DockPosition position,
    required double maxScale,
  }) {
    final axis = position.axis;
    final scales = Magnification.scalesFor(
      count: apps.length,
      slotExtent: metrics.slot,
      pointer: _pointer,
      maxScale: maxScale,
      intensity: _magnify.value,
    );

    final hoveredIndex = _hovering && _pointer != null && !drag.isDragging
        ? ((_pointer! / metrics.slot) + (apps.length - 1) / 2).round().clamp(
            0,
            math.max(0, apps.length - 1),
          )
        : null;

    final otherCount = drag.isDragging ? apps.length - 1 : apps.length;
    final target = drag.targetIndex;
    final slots = <Widget>[];
    var k = 0; // index among apps that are not being dragged
    for (var i = 0; i < apps.length; i++) {
      final app = apps[i];
      final isDragged = app.id == drag.draggingId;
      var leading = 0.0;
      var trailing = 0.0;
      if (!isDragged) {
        if (drag.isDragging && target == k) leading = metrics.slot;
        if (drag.isDragging && target == otherCount && k == otherCount - 1) {
          trailing = metrics.slot;
        }
        k++;
      }
      slots.add(
        _DockSlot(
          key: ValueKey(app.id),
          app: app,
          scale: scales[i],
          metrics: metrics,
          position: position,
          collapsed: isDragged && apps.length > 1,
          leadingGap: leading,
          trailingGap: trailing,
          showTooltip: hoveredIndex == i,
          icon: (size) => DockIcon(
            app: app,
            size: size,
            baseSize: metrics.iconSize,
            position: position,
            onLaunch: () => _launch(app),
            onQuit: () => _quit(app),
            onMove: (delta) => _move(app, delta),
            onRemove: () => _remove(app),
            onDragStarted: () => _onDragStarted(app, i),
            onDragUpdate: (global) => _onDragUpdate(global, metrics),
            onDragEnd: (details) => _onDragEnd(app, details),
          ),
        ),
      );
    }

    final crossAlignment = position == DockPosition.left
        ? CrossAxisAlignment.start
        : CrossAxisAlignment.end;

    final padding = switch (position) {
      DockPosition.bottom => EdgeInsets.fromLTRB(
        metrics.mainPadding,
        metrics.outerPadding,
        metrics.mainPadding,
        0,
      ),
      DockPosition.left => EdgeInsets.fromLTRB(
        0,
        metrics.mainPadding,
        metrics.outerPadding,
        metrics.mainPadding,
      ),
      DockPosition.right => EdgeInsets.fromLTRB(
        metrics.outerPadding,
        metrics.mainPadding,
        0,
        metrics.mainPadding,
      ),
    };

    final glass = switch (position) {
      DockPosition.bottom => Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        height: metrics.thickness,
        child: const DockGlass(),
      ),
      DockPosition.left => Positioned(
        top: 0,
        bottom: 0,
        left: 0,
        width: metrics.thickness,
        child: const DockGlass(),
      ),
      DockPosition.right => Positioned(
        top: 0,
        bottom: 0,
        right: 0,
        width: metrics.thickness,
        child: const DockGlass(),
      ),
    };

    return ConstrainedBox(
      constraints: axis == Axis.horizontal
          ? BoxConstraints(minWidth: metrics.iconSize * 2)
          : BoxConstraints(minHeight: metrics.iconSize * 2),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: position.alignment,
        children: [
          glass,
          Padding(
            padding: padding,
            child: Flex(
              key: _flexKey,
              direction: axis,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: crossAlignment,
              children: slots,
            ),
          ),
        ],
      ),
    );
  }
}

/// One app's slot: animated drag gaps, the (magnified) icon, its running
/// indicator and tooltip.
class _DockSlot extends StatelessWidget {
  const _DockSlot({
    required this.app,
    required this.scale,
    required this.metrics,
    required this.position,
    required this.collapsed,
    required this.leadingGap,
    required this.trailingGap,
    required this.showTooltip,
    required this.icon,
    super.key,
  });

  final DockApp app;
  final double scale;
  final DockMetrics metrics;
  final DockPosition position;
  final bool collapsed;
  final double leadingGap;
  final double trailingGap;
  final bool showTooltip;
  final Widget Function(double size) icon;

  @override
  Widget build(BuildContext context) {
    final duration = context.motion(Motion.medium);
    final axis = position.axis;

    Widget gap(double extent) => TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: extent),
      duration: duration,
      curve: Motion.standard,
      builder: (context, value, _) => axis == Axis.horizontal
          ? SizedBox(width: value)
          : SizedBox(height: value),
    );

    // Animates 0 → 1 on first build (app appears) and to 0 while dragged.
    final body = TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: collapsed ? 0 : 1),
      duration: duration,
      curve: Motion.standard,
      builder: (context, presence, _) => _buildBody(presence),
    );

    return Flex(
      direction: axis,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: position == DockPosition.left
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [gap(leadingGap), body, gap(trailingGap)],
    );
  }

  Widget _buildBody(double presence) {
    final iconExtent = metrics.iconSize * scale * presence;
    final mainExtent = iconExtent + metrics.spacing * presence;
    final crossExtent = metrics.iconSize * scale + metrics.edgePadding;
    final edge = metrics.edgePadding;
    final indicatorEdge = (edge - RunningIndicator.size) / 2;
    final indicatorMain = (mainExtent - RunningIndicator.size) / 2;
    final iconMain = metrics.spacing * presence / 2;
    final tooltipEdge = edge + metrics.iconSize * scale + 10;

    final tooltip = DockTooltip(
      label: app.label,
      visible: showTooltip,
      slideFrom: position.outward * -0.4,
    );

    final children = switch (position) {
      DockPosition.bottom => [
        Positioned(
          bottom: indicatorEdge,
          left: indicatorMain,
          child: RunningIndicator(visible: app.isRunning),
        ),
        Positioned(bottom: edge, left: iconMain, child: icon(iconExtent)),
        Positioned(
          bottom: tooltipEdge,
          left: -80,
          right: -80,
          child: Center(child: tooltip),
        ),
      ],
      DockPosition.left => [
        Positioned(
          left: indicatorEdge,
          top: indicatorMain,
          child: RunningIndicator(visible: app.isRunning),
        ),
        Positioned(left: edge, top: iconMain, child: icon(iconExtent)),
        Positioned(
          left: tooltipEdge,
          top: -40,
          bottom: -40,
          child: Align(alignment: Alignment.centerLeft, child: tooltip),
        ),
      ],
      DockPosition.right => [
        Positioned(
          right: indicatorEdge,
          top: indicatorMain,
          child: RunningIndicator(visible: app.isRunning),
        ),
        Positioned(right: edge, top: iconMain, child: icon(iconExtent)),
        Positioned(
          right: tooltipEdge,
          top: -40,
          bottom: -40,
          child: Align(alignment: Alignment.centerRight, child: tooltip),
        ),
      ],
    };

    return SizedBox(
      width: position.isVertical ? crossExtent : mainExtent,
      height: position.isVertical ? mainExtent : crossExtent,
      child: Stack(clipBehavior: Clip.none, children: children),
    );
  }
}

/// Thin strip along the screen edge that reveals an auto-hidden dock.
class _EdgeSensor extends StatelessWidget {
  const _EdgeSensor({required this.position, required this.onReveal});

  final DockPosition position;
  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) {
    const thickness = 6.0;
    final sensor = MouseRegion(
      opaque: false,
      onEnter: (_) => onReveal(),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onReveal,
      ),
    );
    return switch (position) {
      DockPosition.bottom => Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        height: thickness,
        child: sensor,
      ),
      DockPosition.left => Positioned(
        top: 0,
        bottom: 0,
        left: 0,
        width: thickness,
        child: sensor,
      ),
      DockPosition.right => Positioned(
        top: 0,
        bottom: 0,
        right: 0,
        width: thickness,
        child: sensor,
      ),
    };
  }
}
