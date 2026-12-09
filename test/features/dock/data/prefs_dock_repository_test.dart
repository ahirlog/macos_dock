import 'package:flutter_test/flutter_test.dart';
import 'package:macos_dock/features/dock/data/prefs_dock_repository.dart';
import 'package:macos_dock/features/dock/domain/default_dock_apps.dart';
import 'package:macos_dock/features/dock/domain/dock_position.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<PrefsDockRepository> repo([
    Map<String, Object> values = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(values);
    return PrefsDockRepository(await SharedPreferences.getInstance());
  }

  test('returns null when nothing is stored', () async {
    final r = await repo();
    expect(r.loadApps(), isNull);
    expect(r.loadSettings(), isNull);
  });

  test('round-trips apps and settings', () async {
    final r = await repo();
    final apps = defaultDockApps.reversed.toList();
    const settings = DockSettings(position: DockPosition.left, iconSize: 60);

    await r.saveApps(apps);
    await r.saveSettings(settings);

    expect(r.loadApps(), apps);
    expect(r.loadSettings(), settings);
  });

  test('returns null for corrupt data', () async {
    final r = await repo({
      PrefsDockRepository.appsKey: '{not json',
      PrefsDockRepository.settingsKey: '[1, 2]',
    });
    expect(r.loadApps(), isNull);
    expect(r.loadSettings(), isNull);
  });

  test('drops apps whose icon is unknown', () async {
    final r = await repo({
      PrefsDockRepository.appsKey:
          '[{"id":"x","label":"X","iconKey":"gone","colorValue":0},'
          '{"id":"mail","label":"Mail","iconKey":"mail","colorValue":0}]',
    });
    expect(r.loadApps()!.map((a) => a.id), ['mail']);
  });
}
