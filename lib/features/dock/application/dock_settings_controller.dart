import 'dart:async';

import 'package:macos_dock/features/dock/data/prefs_dock_repository.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dock_settings_controller.g.dart';

@Riverpod(keepAlive: true)
class DockSettingsController extends _$DockSettingsController {
  @override
  DockSettings build() =>
      ref.watch(dockRepositoryProvider).loadSettings() ?? const DockSettings();

  void update(DockSettings Function(DockSettings current) change) =>
      _commit(change(state));

  void reset() => _commit(const DockSettings());

  void _commit(DockSettings next) {
    if (next == state) return;
    state = next;
    unawaited(ref.read(dockRepositoryProvider).saveSettings(next));
  }
}
