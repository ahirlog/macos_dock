import 'package:flutter/cupertino.dart';

/// Maps serialisable icon keys to constant [IconData]s.
///
/// Keeping every icon as a compile-time constant preserves icon-font tree
/// shaking in release builds.
abstract final class DockIconRegistry {
  static const Map<String, IconData> icons = {
    'finder': CupertinoIcons.smiley,
    'safari': CupertinoIcons.compass,
    'messages': CupertinoIcons.chat_bubble_fill,
    'mail': CupertinoIcons.mail_solid,
    'phone': CupertinoIcons.phone_fill,
    'camera': CupertinoIcons.camera_fill,
    'photos': CupertinoIcons.photo_fill_on_rectangle_fill,
    'music': CupertinoIcons.music_note_2,
    'notes': CupertinoIcons.pencil_outline,
    'settings': CupertinoIcons.gear_solid,
  };

  static const IconData fallback = CupertinoIcons.app;

  static bool contains(String key) => icons.containsKey(key);

  static IconData resolve(String key) => icons[key] ?? fallback;
}
