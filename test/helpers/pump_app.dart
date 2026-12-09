import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:macos_dock/core/providers/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Creates a [ProviderContainer] backed by in-memory [SharedPreferences].
Future<ProviderContainer> createTestContainer({
  Map<String, Object> prefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final instance = await SharedPreferences.getInstance();
  return ProviderContainer.test(
    overrides: [sharedPreferencesProvider.overrideWithValue(instance)],
  );
}

extension PumpApp on WidgetTester {
  /// Pumps [child] inside a `MaterialApp` + `Scaffold`, wired to a fresh
  /// test container which is returned for assertions.
  Future<ProviderContainer> pumpApp(
    Widget child, {
    Map<String, Object> prefs = const {},
    Size surfaceSize = const Size(1200, 800),
  }) async {
    final container = await runAsync(() => createTestContainer(prefs: prefs));
    await binding.setSurfaceSize(surfaceSize);
    addTearDown(() => binding.setSurfaceSize(null));
    await pumpWidget(
      UncontrolledProviderScope(
        container: container!,
        child: MaterialApp(home: Scaffold(body: child)),
      ),
    );
    return container;
  }
}
