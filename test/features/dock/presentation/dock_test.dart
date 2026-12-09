import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:macos_dock/features/dock/application/dock_controller.dart';
import 'package:macos_dock/features/dock/data/prefs_dock_repository.dart';
import 'package:macos_dock/features/dock/domain/default_dock_apps.dart';
import 'package:macos_dock/features/dock/domain/dock_position.dart';
import 'package:macos_dock/features/dock/domain/dock_settings.dart';
import 'package:macos_dock/features/dock/presentation/dock.dart';
import 'package:macos_dock/features/dock/presentation/widgets/app_icon_tile.dart';

import '../../../helpers/pump_app.dart';

void main() {
  const metrics = DockMetrics(52);

  Finder tileOf(String id) =>
      find.byWidgetPredicate((w) => w is AppIconTile && w.app.id == id);

  List<String> ids(ProviderContainer c) =>
      c.read(dockControllerProvider).map((a) => a.id).toList();

  /// Drags [id] by [offset] in small steps so drag targets see every move.
  Future<void> dragIcon(WidgetTester tester, String id, Offset offset) async {
    final gesture = await tester.startGesture(tester.getCenter(tileOf(id)));
    const steps = 12;
    for (var i = 0; i < steps; i++) {
      await gesture.moveBy(offset / steps.toDouble());
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets('renders every default app', (tester) async {
    await tester.pumpApp(const Dock());
    await tester.pumpAndSettle();
    for (final app in defaultDockApps) {
      expect(tileOf(app.id), findsOneWidget);
      expect(find.bySemanticsLabel(app.label), findsOneWidget);
    }
  });

  testWidgets('tap launches the app and updates semantics', (tester) async {
    final container = await tester.pumpApp(const Dock());
    await tester.pumpAndSettle();

    await tester.tap(tileOf('music'));
    await tester.pumpAndSettle();

    final music = container
        .read(dockControllerProvider)
        .firstWhere((a) => a.id == 'music');
    expect(music.isRunning, isTrue);
    expect(container.read(activeAppProvider), 'Music');
    expect(find.bySemanticsLabel('Music, running'), findsOneWidget);
  });

  testWidgets('dragging along the dock reorders', (tester) async {
    final container = await tester.pumpApp(const Dock());
    await tester.pumpAndSettle();

    await dragIcon(tester, 'finder', Offset(metrics.slot * 3, 0));

    expect(ids(container).indexOf('finder'), 3);
    expect(ids(container), hasLength(defaultDockApps.length));
  });

  testWidgets('dragging far out removes with undo', (tester) async {
    final container = await tester.pumpApp(const Dock());
    await tester.pumpAndSettle();

    await dragIcon(tester, 'photos', const Offset(0, -300));

    expect(ids(container), isNot(contains('photos')));
    expect(find.text('Removed Photos from the Dock'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(ids(container).indexOf('photos'), 6);
  });

  testWidgets('a small drag out snaps back without removing', (tester) async {
    final container = await tester.pumpApp(const Dock());
    await tester.pumpAndSettle();

    // Ends just above the shelf: inside the removal threshold.
    await dragIcon(tester, 'photos', Offset(0, -metrics.thickness));

    expect(ids(container), contains('photos'));
  });

  testWidgets('hovering magnifies the icon under the pointer most', (
    tester,
  ) async {
    await tester.pumpApp(const Dock());
    await tester.pumpAndSettle();
    final before = tester.getSize(tileOf('mail')).width;

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: tester.getCenter(tileOf('mail')));
    addTearDown(mouse.removePointer);
    await mouse.moveBy(const Offset(1, 0));
    await tester.pumpAndSettle();

    final mail = tester.getSize(tileOf('mail')).width;
    final far = tester.getSize(tileOf('settings')).width;
    expect(mail, greaterThan(before * 1.5));
    expect(far, closeTo(before, 0.5));
  });

  testWidgets('left-docked: dragging down reorders to the end', (tester) async {
    final container = await tester.pumpApp(
      const Dock(),
      prefs: {
        PrefsDockRepository.settingsKey: jsonEncode(
          const DockSettings(position: DockPosition.left).toJson(),
        ),
      },
    );
    await tester.pumpAndSettle();
    final finder = tester.getCenter(tileOf('finder'));
    final settings = tester.getCenter(tileOf('settings'));
    expect(finder.dx, closeTo(settings.dx, 0.5), reason: 'vertical column');

    await dragIcon(tester, 'finder', Offset(0, metrics.slot * 9.4));
    expect(ids(container).last, 'finder');
  });

  testWidgets('auto-hide slides the dock away until the edge is hit', (
    tester,
  ) async {
    await tester.pumpApp(
      const Dock(),
      prefs: {
        PrefsDockRepository.settingsKey: jsonEncode(
          const DockSettings(autoHide: true).toJson(),
        ),
      },
    );
    await tester.pumpAndSettle();
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: tester.getCenter(tileOf('mail')));
    await mouse.moveBy(const Offset(1, 0));
    await tester.pumpAndSettle();
    final shown = tester.getCenter(tileOf('mail')).dy;

    await mouse.moveTo(const Offset(600, 200));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(tester.getCenter(tileOf('mail')).dy, greaterThan(800));

    await mouse.moveTo(const Offset(600, 798));
    await tester.pumpAndSettle();
    expect(tester.getCenter(tileOf('mail')).dy, closeTo(shown, 40));
  });
}
