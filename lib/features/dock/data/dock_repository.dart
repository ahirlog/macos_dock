import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';

/// Persistence boundary for the dock feature.
abstract interface class DockRepository {
  /// Persisted apps, or `null` when nothing (valid) is stored.
  List<DockApp>? loadApps();

  Future<void> saveApps(List<DockApp> apps);

  /// Persisted settings, or `null` when nothing (valid) is stored.
  DockSettings? loadSettings();

  Future<void> saveSettings(DockSettings settings);
}
