import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:macos_dock/core/providers/shared_preferences_provider.dart';
import 'package:macos_dock/features/dock/data/dock_repository.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/domain/dock_icon_registry.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'prefs_dock_repository.g.dart';

@Riverpod(keepAlive: true)
DockRepository dockRepository(Ref ref) =>
    PrefsDockRepository(ref.watch(sharedPreferencesProvider));

/// [DockRepository] backed by [SharedPreferences] JSON blobs.
class PrefsDockRepository implements DockRepository {
  PrefsDockRepository(this._prefs);

  static const appsKey = 'dock.apps.v1';
  static const settingsKey = 'dock.settings.v1';

  final SharedPreferences _prefs;

  @override
  List<DockApp>? loadApps() {
    final raw = _prefs.getString(appsKey);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => DockApp.fromJson(e as Map<String, dynamic>))
          // Drop entries whose icon no longer exists in this build.
          .where((app) => DockIconRegistry.contains(app.iconKey))
          .toList(growable: false);
    } on Object catch (error) {
      debugPrint('Discarding corrupt dock apps: $error');
      return null;
    }
  }

  @override
  Future<void> saveApps(List<DockApp> apps) => _prefs.setString(
    appsKey,
    jsonEncode(apps.map((a) => a.toJson()).toList()),
  );

  @override
  DockSettings? loadSettings() {
    final raw = _prefs.getString(settingsKey);
    if (raw == null) return null;
    try {
      return DockSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object catch (error) {
      debugPrint('Discarding corrupt dock settings: $error');
      return null;
    }
  }

  @override
  Future<void> saveSettings(DockSettings settings) =>
      _prefs.setString(settingsKey, jsonEncode(settings.toJson()));
}
