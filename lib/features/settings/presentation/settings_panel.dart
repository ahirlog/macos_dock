import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_dock/features/dock/application/dock_controller.dart';
import 'package:macos_dock/features/dock/application/dock_settings_controller.dart';
import 'package:macos_dock/features/dock/domain/dock_position.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';
import 'package:macos_dock/features/dock/presentation/widgets/dock_glass.dart';

/// Floating glass panel bound to [DockSettingsController].
class SettingsPanel extends ConsumerWidget {
  const SettingsPanel({required this.onClose, super.key});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(dockSettingsControllerProvider);
    final controller = ref.read(dockSettingsControllerProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 300,
      child: DockGlass(
        radius: 16,
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 10, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Dock',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: onClose,
                    ),
                  ],
                ),
                _Labeled(
                  label: 'Size',
                  child: Slider(
                    value: settings.iconSize,
                    min: DockSettings.minIconSize,
                    max: DockSettings.maxIconSize,
                    label: settings.iconSize.round().toString(),
                    onChanged: (v) =>
                        controller.update((s) => s.copyWith(iconSize: v)),
                  ),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: const Text('Magnification'),
                  value: settings.magnifyEnabled,
                  onChanged: (v) =>
                      controller.update((s) => s.copyWith(magnifyEnabled: v)),
                ),
                AnimatedOpacity(
                  opacity: settings.magnifyEnabled ? 1 : 0.4,
                  duration: const Duration(milliseconds: 150),
                  child: Slider(
                    value: settings.magnification,
                    min: DockSettings.minMagnification,
                    max: DockSettings.maxMagnification,
                    label: '${settings.magnification.toStringAsFixed(1)}×',
                    onChanged: settings.magnifyEnabled
                        ? (v) => controller.update(
                            (s) => s.copyWith(magnification: v),
                          )
                        : null,
                  ),
                ),
                _Labeled(
                  label: 'Position on screen',
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6, bottom: 4),
                    child: SegmentedButton<DockPosition>(
                      showSelectedIcon: false,
                      segments: [
                        for (final p in DockPosition.values)
                          ButtonSegment(value: p, label: Text(p.label)),
                      ],
                      selected: {settings.position},
                      onSelectionChanged: (selection) => controller.update(
                        (s) => s.copyWith(position: selection.first),
                      ),
                    ),
                  ),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: const Text('Automatically hide and show'),
                  value: settings.autoHide,
                  onChanged: (v) =>
                      controller.update((s) => s.copyWith(autoHide: v)),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: const Text('Dark appearance'),
                  value: settings.darkMode,
                  onChanged: (v) =>
                      controller.update((s) => s.copyWith(darkMode: v)),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: controller.reset,
                        child: const Text('Default settings'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.tonal(
                        onPressed: ref
                            .read(dockControllerProvider.notifier)
                            .reset,
                        child: const Text('Reset Dock'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        child,
      ],
    );
  }
}
