// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_app.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DockApp _$DockAppFromJson(Map<String, dynamic> json) => _DockApp(
  id: json['id'] as String,
  label: json['label'] as String,
  iconKey: json['iconKey'] as String,
  colorValue: (json['colorValue'] as num).toInt(),
  isRunning: json['isRunning'] as bool? ?? false,
);

Map<String, dynamic> _$DockAppToJson(_DockApp instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'iconKey': instance.iconKey,
  'colorValue': instance.colorValue,
  'isRunning': instance.isRunning,
};
