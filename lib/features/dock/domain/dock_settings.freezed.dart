// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dock_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DockSettings {

 DockPosition get position; double get iconSize; double get magnification; bool get magnifyEnabled; bool get autoHide; bool get darkMode;
/// Create a copy of DockSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DockSettingsCopyWith<DockSettings> get copyWith => _$DockSettingsCopyWithImpl<DockSettings>(this as DockSettings, _$identity);

  /// Serializes this DockSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DockSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DockSettings&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.iconSize, _this.iconSize) || other.iconSize == _this.iconSize)&&(identical(other.magnification, _this.magnification) || other.magnification == _this.magnification)&&(identical(other.magnifyEnabled, _this.magnifyEnabled) || other.magnifyEnabled == _this.magnifyEnabled)&&(identical(other.autoHide, _this.autoHide) || other.autoHide == _this.autoHide)&&(identical(other.darkMode, _this.darkMode) || other.darkMode == _this.darkMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DockSettings;
  return Object.hash(runtimeType,_this.position,_this.iconSize,_this.magnification,_this.magnifyEnabled,_this.autoHide,_this.darkMode);
}

@override
String toString() {
  final _this = this as DockSettings;
  return 'DockSettings(position: ${_this.position}, iconSize: ${_this.iconSize}, magnification: ${_this.magnification}, magnifyEnabled: ${_this.magnifyEnabled}, autoHide: ${_this.autoHide}, darkMode: ${_this.darkMode})';
}


}

/// @nodoc
abstract mixin class $DockSettingsCopyWith<$Res>  {
  factory $DockSettingsCopyWith(DockSettings value, $Res Function(DockSettings) _then) = _$DockSettingsCopyWithImpl;
@useResult
$Res call({
 DockPosition position, double iconSize, double magnification, bool magnifyEnabled, bool autoHide, bool darkMode
});




}
/// @nodoc
class _$DockSettingsCopyWithImpl<$Res>
    implements $DockSettingsCopyWith<$Res> {
  _$DockSettingsCopyWithImpl(this._self, this._then);

  final DockSettings _self;
  final $Res Function(DockSettings) _then;

/// Create a copy of DockSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? iconSize = null,Object? magnification = null,Object? magnifyEnabled = null,Object? autoHide = null,Object? darkMode = null,}) {
  return _then(DockSettings(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as DockPosition,iconSize: null == iconSize ? _self.iconSize : iconSize // ignore: cast_nullable_to_non_nullable
as double,magnification: null == magnification ? _self.magnification : magnification // ignore: cast_nullable_to_non_nullable
as double,magnifyEnabled: null == magnifyEnabled ? _self.magnifyEnabled : magnifyEnabled // ignore: cast_nullable_to_non_nullable
as bool,autoHide: null == autoHide ? _self.autoHide : autoHide // ignore: cast_nullable_to_non_nullable
as bool,darkMode: null == darkMode ? _self.darkMode : darkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DockSettings].
extension DockSettingsPatterns on DockSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DockSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DockSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DockSettings value)  $default,){
final _that = this;
switch (_that) {
case _DockSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DockSettings value)?  $default,){
final _that = this;
switch (_that) {
case _DockSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DockPosition position,  double iconSize,  double magnification,  bool magnifyEnabled,  bool autoHide,  bool darkMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DockSettings() when $default != null:
return $default(_that.position,_that.iconSize,_that.magnification,_that.magnifyEnabled,_that.autoHide,_that.darkMode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DockPosition position,  double iconSize,  double magnification,  bool magnifyEnabled,  bool autoHide,  bool darkMode)  $default,) {final _that = this;
switch (_that) {
case _DockSettings():
return $default(_that.position,_that.iconSize,_that.magnification,_that.magnifyEnabled,_that.autoHide,_that.darkMode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DockPosition position,  double iconSize,  double magnification,  bool magnifyEnabled,  bool autoHide,  bool darkMode)?  $default,) {final _that = this;
switch (_that) {
case _DockSettings() when $default != null:
return $default(_that.position,_that.iconSize,_that.magnification,_that.magnifyEnabled,_that.autoHide,_that.darkMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DockSettings implements DockSettings {
  const _DockSettings({this.position = DockPosition.bottom, this.iconSize = DockSettings.defaultIconSize, this.magnification = DockSettings.defaultMagnification, this.magnifyEnabled = true, this.autoHide = false, this.darkMode = false});
  factory _DockSettings.fromJson(Map<String, dynamic> json) => _$DockSettingsFromJson(json);

@override@JsonKey() final  DockPosition position;
@override@JsonKey() final  double iconSize;
@override@JsonKey() final  double magnification;
@override@JsonKey() final  bool magnifyEnabled;
@override@JsonKey() final  bool autoHide;
@override@JsonKey() final  bool darkMode;

/// Create a copy of DockSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DockSettingsCopyWith<_DockSettings> get copyWith => __$DockSettingsCopyWithImpl<_DockSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DockSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DockSettings&&(identical(other.position, position) || other.position == position)&&(identical(other.iconSize, iconSize) || other.iconSize == iconSize)&&(identical(other.magnification, magnification) || other.magnification == magnification)&&(identical(other.magnifyEnabled, magnifyEnabled) || other.magnifyEnabled == magnifyEnabled)&&(identical(other.autoHide, autoHide) || other.autoHide == autoHide)&&(identical(other.darkMode, darkMode) || other.darkMode == darkMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,position,iconSize,magnification,magnifyEnabled,autoHide,darkMode);
}

@override
String toString() {
    return 'DockSettings(position: $position, iconSize: $iconSize, magnification: $magnification, magnifyEnabled: $magnifyEnabled, autoHide: $autoHide, darkMode: $darkMode)';
}


}

/// @nodoc
abstract mixin class _$DockSettingsCopyWith<$Res> implements $DockSettingsCopyWith<$Res> {
  factory _$DockSettingsCopyWith(_DockSettings value, $Res Function(_DockSettings) _then) = __$DockSettingsCopyWithImpl;
@override @useResult
$Res call({
 DockPosition position, double iconSize, double magnification, bool magnifyEnabled, bool autoHide, bool darkMode
});




}
/// @nodoc
class __$DockSettingsCopyWithImpl<$Res>
    implements _$DockSettingsCopyWith<$Res> {
  __$DockSettingsCopyWithImpl(this._self, this._then);

  final _DockSettings _self;
  final $Res Function(_DockSettings) _then;

/// Create a copy of DockSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? iconSize = null,Object? magnification = null,Object? magnifyEnabled = null,Object? autoHide = null,Object? darkMode = null,}) {
  return _then(_DockSettings(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as DockPosition,iconSize: null == iconSize ? _self.iconSize : iconSize // ignore: cast_nullable_to_non_nullable
as double,magnification: null == magnification ? _self.magnification : magnification // ignore: cast_nullable_to_non_nullable
as double,magnifyEnabled: null == magnifyEnabled ? _self.magnifyEnabled : magnifyEnabled // ignore: cast_nullable_to_non_nullable
as bool,autoHide: null == autoHide ? _self.autoHide : autoHide // ignore: cast_nullable_to_non_nullable
as bool,darkMode: null == darkMode ? _self.darkMode : darkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
