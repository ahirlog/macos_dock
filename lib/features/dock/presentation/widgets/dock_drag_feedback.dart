import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';
import 'package:macos_dock/features/dock/application/dock_drag_controller.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/presentation/widgets/app_icon_tile.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_tooltip.dart';

/// The icon that follows the pointer while dragging.
///
/// Centred on the pointer (used with `pointerDragAnchorStrategy`), lifted
/// with a small scale-up, and switched to a "remove" look once the pointer
/// is far enough from the dock that releasing would remove the app.
class DockDragFeedback extends ConsumerWidget {
  const DockDragFeedback({required this.app, required this.size, super.key});

  final DockApp app;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final willRemove = ref.watch(
      dockDragControllerProvider.select((s) => s.willRemove),
    );
    final duration = context.motion(Motion.fast);

    return Material(
      type: MaterialType.transparency,
      child: Transform.translate(
        offset: Offset(-size / 2, -size / 2),
        child: SizedBox.square(
          dimension: size,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 1, end: 1.12),
                duration: duration,
                curve: Motion.spring,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: AnimatedOpacity(
                  opacity: willRemove ? 0.55 : 1,
                  duration: duration,
                  child: AppIconTile(app: app, size: size),
                ),
              ),
              Positioned(
                top: -6,
                left: -6,
                child: AnimatedScale(
                  scale: willRemove ? 1 : 0,
                  duration: duration,
                  curve: Motion.spring,
                  child: const _RemoveBadge(),
                ),
              ),
              Positioned(
                bottom: size + 14,
                left: -80,
                right: -80,
                child: Center(
                  child: DockTooltip(
                    label: 'Remove',
                    visible: willRemove,
                    slideFrom: const Offset(0, 0.3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RemoveBadge extends StatelessWidget {
  const _RemoveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: const Color(0xFF8E8E93),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: const Icon(Icons.remove, size: 14, color: Colors.white),
    );
  }
}
