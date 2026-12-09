import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:macos_dock/app/theme/dock_theme.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/domain/dock_position.dart';
import 'package:macos_dock/features/dock/presentation/widgets/app_icon_tile.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_drag_feedback.dart';

/// Moves the focused icon by [delta] slots (keyboard reordering).
class MoveDockIconIntent extends Intent {
  const MoveDockIconIntent(this.delta);
  final int delta;
}

/// Removes the focused icon from the dock.
class RemoveDockIconIntent extends Intent {
  const RemoveDockIconIntent();
}

/// A single interactive dock icon.
///
/// Handles tap / secondary tap, keyboard shortcuts, focus ring, dragging and
/// the launch bounce (played whenever [DockApp.isRunning] turns `true`).
class DockIcon extends StatefulWidget {
  const DockIcon({
    required this.app,
    required this.size,
    required this.baseSize,
    required this.position,
    required this.onLaunch,
    required this.onQuit,
    required this.onMove,
    required this.onRemove,
    required this.onDragStarted,
    required this.onDragUpdate,
    required this.onDragEnd,
    super.key,
  });

  final DockApp app;

  /// Current (possibly magnified) size.
  final double size;

  /// Un-magnified icon size; used for the drag feedback and bounce height.
  final double baseSize;
  final DockPosition position;
  final VoidCallback onLaunch;
  final VoidCallback onQuit;
  final ValueChanged<int> onMove;
  final VoidCallback onRemove;
  final VoidCallback onDragStarted;
  final ValueChanged<Offset> onDragUpdate;
  final ValueChanged<DraggableDetails> onDragEnd;

  @override
  State<DockIcon> createState() => _DockIconState();
}

class _DockIconState extends State<DockIcon>
    with SingleTickerProviderStateMixin {
  static const _shortcuts = <ShortcutActivator, Intent>{
    SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
    SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
    SingleActivator(LogicalKeyboardKey.arrowLeft, alt: true):
        MoveDockIconIntent(-1),
    SingleActivator(LogicalKeyboardKey.arrowUp, alt: true): MoveDockIconIntent(
      -1,
    ),
    SingleActivator(LogicalKeyboardKey.arrowRight, alt: true):
        MoveDockIconIntent(1),
    SingleActivator(LogicalKeyboardKey.arrowDown, alt: true):
        MoveDockIconIntent(1),
    SingleActivator(LogicalKeyboardKey.delete): RemoveDockIconIntent(),
    SingleActivator(LogicalKeyboardKey.backspace): RemoveDockIconIntent(),
  };

  /// Three decaying hops away from the screen edge.
  static final _bounceTween = TweenSequence<double>([
    for (final height in const [1.0, 0.55, 0.22]) ...[
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0,
          end: height,
        ).chain(CurveTween(curve: Curves.easeOutQuad)),
        weight: height,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: height,
          end: 0,
        ).chain(CurveTween(curve: Curves.easeInQuad)),
        weight: height,
      ),
    ],
  ]);

  late final AnimationController _bounce = AnimationController(
    vsync: this,
    duration: Motion.bounce,
  );
  late final Animation<double> _bounceHeight = _bounceTween.animate(_bounce);

  bool _focused = false;

  late final Map<Type, Action<Intent>> _actions = {
    ActivateIntent: CallbackAction<ActivateIntent>(
      onInvoke: (_) => widget.onLaunch(),
    ),
    MoveDockIconIntent: CallbackAction<MoveDockIconIntent>(
      onInvoke: (intent) => widget.onMove(intent.delta),
    ),
    RemoveDockIconIntent: CallbackAction<RemoveDockIconIntent>(
      onInvoke: (_) => widget.onRemove(),
    ),
  };

  @override
  void didUpdateWidget(DockIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.app.isRunning && widget.app.isRunning) {
      if (!context.reduceMotion) _bounce.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _bounce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final tile = AppIconTile(
      app: app,
      size: widget.size,
      focusColor: _focused ? context.dockTheme.focusColor : null,
    );

    final bouncing = AnimatedBuilder(
      animation: _bounceHeight,
      builder: (context, child) => Transform.translate(
        offset:
            widget.position.outward *
            (_bounceHeight.value * widget.baseSize * 0.55),
        child: child,
      ),
      child: tile,
    );

    return Semantics(
      button: true,
      label: app.isRunning ? '${app.label}, running' : app.label,
      onTapHint: app.isRunning ? 'Switch to' : 'Open',
      child: FocusableActionDetector(
        shortcuts: _shortcuts,
        actions: _actions,
        mouseCursor: SystemMouseCursors.click,
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        child: GestureDetector(
          onTap: widget.onLaunch,
          onSecondaryTap: widget.onQuit,
          child: Draggable<String>(
            data: app.id,
            dragAnchorStrategy: pointerDragAnchorStrategy,
            feedback: DockDragFeedback(app: app, size: widget.baseSize),
            childWhenDragging: const SizedBox.shrink(),
            onDragStarted: widget.onDragStarted,
            onDragUpdate: (details) =>
                widget.onDragUpdate(details.globalPosition),
            onDragEnd: widget.onDragEnd,
            child: bouncing,
          ),
        ),
      ),
    );
  }
}
