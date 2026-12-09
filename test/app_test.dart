import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:macos_dock/app/app.dart';
import 'package:macos_dock/core/providers/shared_preferences_provider.dart';
import 'package:macos_dock/features/dock/presentation/dock.dart';
import 'package:macos_dock/features/settings/presentation/settings_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('app boots into the desktop and opens settings', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    SharedPreferences.setMockInitialValues({});
    final prefs = await tester.runAsync(SharedPreferences.getInstance);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs!)],
        child: const App(),
      ),
    );
    await tester.pump();

    expect(find.byType(Dock), findsOneWidget);
    expect(find.text('Desktop'), findsOneWidget);

    await tester.tap(find.byTooltip('Dock settings'));
    await tester.pump();
    final panel = tester.widget<AnimatedOpacity>(
      find
          .ancestor(
            of: find.byType(SettingsPanel),
            matching: find.byType(AnimatedOpacity),
          )
          .first,
    );
    expect(panel.opacity, 1);
  });
}
