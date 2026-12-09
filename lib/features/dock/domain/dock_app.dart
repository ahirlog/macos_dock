import 'package:freezed_annotation/freezed_annotation.dart';

part 'dock_app.freezed.dart';
part 'dock_app.g.dart';

/// An application pinned to the dock.
///
/// [iconKey] references an entry in `DockIconRegistry` instead of storing
/// `IconData` directly, so the model stays JSON-serialisable and icon fonts
/// remain tree-shakable.
@freezed
abstract class DockApp with _$DockApp {
  const factory DockApp({
    required String id,
    required String label,
    required String iconKey,
    required int colorValue,
    @Default(false) bool isRunning,
  }) = _DockApp;

  factory DockApp.fromJson(Map<String, dynamic> json) =>
      _$DockAppFromJson(json);
}
