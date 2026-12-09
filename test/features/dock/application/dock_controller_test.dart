import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:macos_dock/features/dock/application/dock_controller.dart';
import 'package:macos_dock/features/dock/application/dock_settings_controller.dart';
import 'package:macos_dock/features/dock/data/dock_repository.dart';
import 'package:macos_dock/features/dock/data/prefs_dock_repository.dart';
import 'package:macos_dock/features/dock/domain/default_dock_apps.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements DockRepository;

void main() {
  late _MockRepository repository;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(<DockApp>[]);
    registerFallbackValue(const DockSettings());
  });

  setUp(() {
    repository = _MockRepository();
    when(() => repository.loadApps()).thenReturn(null);
    when(() => repository.loadSettings()).thenReturn(null);
    when(() => repository.saveApps(any())).thenAnswer((_) async {});
    when(() => repository.saveSettings(any())).thenAnswer((_) async {});
    container = ProviderContainer.test(
      overrides: [dockRepositoryProvider.overrideWithValue(repository)],
    );
  });

  List<String> ids() =>
      container.read(dockControllerProvider).map((a) => a.id).toList();
  DockController controller() =>
      container.read(dockControllerProvider.notifier);

  group('DockController', () {
    test('starts with the defaults when nothing is persisted', () {
      expect(container.read(dockControllerProvider), defaultDockApps);
    });

    test('starts with persisted apps when available', () {
      when(() => repository.loadApps())
          .thenReturn(defaultDockApps.take(2).toList());
      expect(container.read(dockControllerProvider), hasLength(2));
    });

    test('reorder moves an app to the target index and persists', () {
      controller().reorder('finder', 3);
      expect(ids().indexOf('finder'), 3);
      expect(ids(), hasLength(defaultDockApps.length));
      verify(() => repository.saveApps(any())).called(1);
    });

    test('reorder clamps and ignores unknown ids / no-ops', () {
      controller().reorder('finder', 999);
      expect(ids().last, 'finder');
      controller()
        ..reorder('nope', 0)
        ..reorder('finder', ids().length - 1);
      verify(() => repository.saveApps(any())).called(1);
    });

    test('remove + restore puts the app back in place', () {
      final removed = controller().remove('mail')!;
      expect(ids(), isNot(contains('mail')));
      controller().restore(removed);
      expect(ids().indexOf('mail'), removed.index);
    });

    test('restore is idempotent', () {
      final removed = controller().remove('mail')!;
      controller()
        ..restore(removed)
        ..restore(removed);
      expect(ids().where((id) => id == 'mail'), hasLength(1));
    });

    test('launch reports first launch only; quit stops it', () {
      expect(controller().launch('music'), isTrue);
      expect(controller().launch('music'), isFalse);
      expect(
        container
            .read(dockControllerProvider)
            .firstWhere((a) => a.id == 'music')
            .isRunning,
        isTrue,
      );
      controller().quit('music');
      expect(
        container
            .read(dockControllerProvider)
            .firstWhere((a) => a.id == 'music')
            .isRunning,
        isFalse,
      );
    });

    test('reset restores the defaults', () {
      controller()
        ..remove('finder')
        ..reorder('mail', 0)
        ..reset();
      expect(container.read(dockControllerProvider), defaultDockApps);
    });
  });

  group('DockSettingsController', () {
    test('update persists changes, skips no-ops, reset restores defaults', () {
      final notifier = container.read(dockSettingsControllerProvider.notifier)
        ..update((s) => s.copyWith(iconSize: 64))
        ..update((s) => s); // no-op
      expect(container.read(dockSettingsControllerProvider).iconSize, 64);
      verify(() => repository.saveSettings(any())).called(1);

      notifier.reset();
      expect(
        container.read(dockSettingsControllerProvider),
        const DockSettings(),
      );
    });
  });
}
