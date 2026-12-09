import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_dock/app/theme/app_theme.dart';
import 'package:macos_dock/features/desktop/presentation/desktop_page.dart';
import 'package:macos_dock/features/dock/application/dock_settings_controller.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(
      dockSettingsControllerProvider.select((s) => s.darkMode),
    );
    return MaterialApp(
      title: 'macOS Dock',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: const DesktopPage(),
    );
  }
}
