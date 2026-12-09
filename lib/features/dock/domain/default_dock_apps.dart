import 'package:macos_dock/features/dock/domain/dock_app.dart';

/// Single source of truth for the initial / reset dock contents.
const List<DockApp> defaultDockApps = [
  DockApp(
    id: 'finder',
    label: 'Finder',
    iconKey: 'finder',
    colorValue: 0xFF1E88E5,
  ),
  DockApp(
    id: 'safari',
    label: 'Safari',
    iconKey: 'safari',
    colorValue: 0xFF039BE5,
  ),
  DockApp(
    id: 'messages',
    label: 'Messages',
    iconKey: 'messages',
    colorValue: 0xFF43A047,
  ),
  DockApp(id: 'mail', label: 'Mail', iconKey: 'mail', colorValue: 0xFF1976D2),
  DockApp(
    id: 'phone',
    label: 'Phone',
    iconKey: 'phone',
    colorValue: 0xFF2E7D32,
  ),
  DockApp(
    id: 'camera',
    label: 'Camera',
    iconKey: 'camera',
    colorValue: 0xFF546E7A,
  ),
  DockApp(
    id: 'photos',
    label: 'Photos',
    iconKey: 'photos',
    colorValue: 0xFFFB8C00,
  ),
  DockApp(
    id: 'music',
    label: 'Music',
    iconKey: 'music',
    colorValue: 0xFFE53935,
  ),
  DockApp(
    id: 'notes',
    label: 'Notes',
    iconKey: 'notes',
    colorValue: 0xFFFDD835,
  ),
  DockApp(
    id: 'settings',
    label: 'Settings',
    iconKey: 'settings',
    colorValue: 0xFF757575,
  ),
];
