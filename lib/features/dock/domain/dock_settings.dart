import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:macos_dock/features/dock/domain/dock_position.dart';

part 'dock_settings.freezed.dart';
part 'dock_settings.g.dart';

/// User-tunable dock preferences.
@freezed
abstract class DockSettings with _$DockSettings {
  const factory DockSettings({
    @Default(DockPosition.bottom) DockPosition position,
    @Default(DockSettings.defaultIconSize) double iconSize,
    @Default(DockSettings.defaultMagnification) double magnification,
    @Default(true) bool magnifyEnabled,
    @Default(false) bool autoHide,
    @Default(false) bool darkMode,
  }) = _DockSettings;

  factory DockSettings.fromJson(Map<String, dynamic> json) =>
      _$DockSettingsFromJson(json);

  static const double defaultIconSize = 52;
  static const double minIconSize = 36;
  static const double maxIconSize = 72;

  /// Maximum scale factor applied to the icon under the pointer.
  static const double defaultMagnification = 1.8;
  static const double minMagnification = 1.2;
  static const double maxMagnification = 2.4;
}
