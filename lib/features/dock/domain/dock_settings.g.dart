// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DockSettings _$DockSettingsFromJson(Map<String, dynamic> json) =>
    _DockSettings(
      position:
          $enumDecodeNullable(_$DockPositionEnumMap, json['position']) ??
          DockPosition.bottom,
      iconSize:
          (json['iconSize'] as num?)?.toDouble() ??
          DockSettings.defaultIconSize,
      magnification:
          (json['magnification'] as num?)?.toDouble() ??
          DockSettings.defaultMagnification,
      magnifyEnabled: json['magnifyEnabled'] as bool? ?? true,
      autoHide: json['autoHide'] as bool? ?? false,
      darkMode: json['darkMode'] as bool? ?? false,
    );

Map<String, dynamic> _$DockSettingsToJson(_DockSettings instance) =>
    <String, dynamic>{
      'position': _$DockPositionEnumMap[instance.position]!,
      'iconSize': instance.iconSize,
      'magnification': instance.magnification,
      'magnifyEnabled': instance.magnifyEnabled,
      'autoHide': instance.autoHide,
      'darkMode': instance.darkMode,
    };

const _$DockPositionEnumMap = {
  DockPosition.bottom: 'bottom',
  DockPosition.left: 'left',
  DockPosition.right: 'right',
};
