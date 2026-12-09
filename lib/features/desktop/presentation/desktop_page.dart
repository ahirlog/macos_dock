import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_dock/core/constants/motion.dart';
import 'package:macos_dock/core/utils/reduced_motion.dart';
import 'package:macos_dock/features/desktop/presentation/widgets/menu_bar.dart';
import 'package:macos_dock/features/desktop/presentation/widgets/wallpaper.dart';
import 'package:macos_dock/features/dock/application/dock_settings_controller.dart';
import 'package:macos_dock/features/dock/presentation/dock.dart';
import 'package:macos_dock/features/settings/presentation/settings_panel.dart';

/// Root screen: wallpaper, menu bar, dock and the settings panel.
class DesktopPage extends ConsumerStatefulWidget {
  const DesktopPage({super.key});

  @override
  ConsumerState<DesktopPage> createState() => _DesktopPageState();
}

class _DesktopPageState extends ConsumerState<DesktopPage> {
  bool _settingsOpen = false;

  void _toggleSettings() => setState(() => _settingsOpen = !_settingsOpen);

  @override
  Widget build(BuildContext context) {
    final position = ref.watch(
      dockSettingsControllerProvider.select((s) => s.position),
    );
    final duration = context.motion(Motion.medium);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Wallpaper(),
          Padding(
            padding: const EdgeInsets.only(top: DesktopMenuBar.height),
            child: AnimatedSwitcher(
              duration: duration,
              switchInCurve: Motion.standard,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.92, end: 1).animate(animation),
                  child: child,
                ),
              ),
              child: Dock(key: ValueKey(position)),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: DesktopMenuBar(
              settingsOpen: _settingsOpen,
              onToggleSettings: _toggleSettings,
            ),
          ),
          Positioned(
            top: DesktopMenuBar.height + 10,
            right: 12,
            child: IgnorePointer(
              ignoring: !_settingsOpen,
              child: AnimatedSlide(
                offset: _settingsOpen ? Offset.zero : const Offset(0, -0.04),
                duration: duration,
                curve: Motion.standard,
                child: AnimatedOpacity(
                  opacity: _settingsOpen ? 1 : 0,
                  duration: duration,
                  child: ExcludeFocus(
                    excluding: !_settingsOpen,
                    child: ExcludeSemantics(
                      excluding: !_settingsOpen,
                      child: SettingsPanel(onClose: _toggleSettings),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
