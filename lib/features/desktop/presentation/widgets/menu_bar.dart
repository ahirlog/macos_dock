import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';
import 'package:macos_dock/features/desktop/application/clock_provider.dart';
import 'package:macos_dock/features/dock/application/dock_controller.dart';
import 'package:macos_dock/features/dock/application/dock_settings_controller.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_glass.dart';

/// Translucent top bar: active app, static menus, appearance toggle,
/// settings button and live clock.
class DesktopMenuBar extends ConsumerWidget {
  const DesktopMenuBar({
    required this.settingsOpen,
    required this.onToggleSettings,
    super.key,
  });

  static const double height = 30;

  final bool settingsOpen;
  final VoidCallback onToggleSettings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeApp = ref.watch(activeAppProvider) ?? 'Desktop';
    final dark = ref.watch(
      dockSettingsControllerProvider.select((s) => s.darkMode),
    );
    final time = ref.watch(clockProvider).value;
    final textStyle = TextStyle(
      fontSize: 13,
      color: Theme.of(context).colorScheme.onSurface,
    );

    return SizedBox(
      height: height,
      child: DockGlass(
        radius: 0,
        child: DefaultTextStyle.merge(
          style: textStyle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                const Icon(CupertinoIcons.circle_grid_hex_fill, size: 16),
                const SizedBox(width: 16),
                AnimatedSwitcher(
                  duration: context.motion(Motion.fast),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.4),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: Text(
                    activeApp,
                    key: ValueKey(activeApp),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 18),
                const Expanded(child: _StaticMenus()),
                _BarButton(
                  tooltip: dark ? 'Light appearance' : 'Dark appearance',
                  icon: dark
                      ? CupertinoIcons.sun_max_fill
                      : CupertinoIcons.moon_fill,
                  onPressed: () => ref
                      .read(dockSettingsControllerProvider.notifier)
                      .update((s) => s.copyWith(darkMode: !s.darkMode)),
                ),
                _BarButton(
                  tooltip: 'Dock settings',
                  icon: CupertinoIcons.slider_horizontal_3,
                  selected: settingsOpen,
                  onPressed: onToggleSettings,
                ),
                const SizedBox(width: 10),
                if (time != null) Text(formatMenuBarTime(time)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StaticMenus extends StatelessWidget {
  const _StaticMenus();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Hide the decorative menus on narrow screens.
        if (constraints.maxWidth < 320) return const SizedBox.shrink();
        return ExcludeSemantics(
          child: Row(
            children: [
              for (final label in ['File', 'Edit', 'View', 'Window', 'Help'])
                Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: Text(label),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _BarButton extends StatelessWidget {
  const _BarButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.selected = false,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(6),
        child: AnimatedContainer(
          duration: context.motion(Motion.fast),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: selected
                ? scheme.onSurface.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 16, color: scheme.onSurface),
        ),
      ),
    );
  }
}
