// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dock_app.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DockApp {

 String get id; String get label; String get iconKey; int get colorValue; bool get isRunning;
/// Create a copy of DockApp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DockAppCopyWith<DockApp> get copyWith => _$DockAppCopyWithImpl<DockApp>(this as DockApp, _$identity);

  /// Serializes this DockApp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DockApp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DockApp&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.colorValue, _this.colorValue) || other.colorValue == _this.colorValue)&&(identical(other.isRunning, _this.isRunning) || other.isRunning == _this.isRunning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DockApp;
  return Object.hash(runtimeType,_this.id,_this.label,_this.iconKey,_this.colorValue,_this.isRunning);
}

@override
String toString() {
  final _this = this as DockApp;
  return 'DockApp(id: ${_this.id}, label: ${_this.label}, iconKey: ${_this.iconKey}, colorValue: ${_this.colorValue}, isRunning: ${_this.isRunning})';
}


}

/// @nodoc
abstract mixin class $DockAppCopyWith<$Res>  {
  factory $DockAppCopyWith(DockApp value, $Res Function(DockApp) _then) = _$DockAppCopyWithImpl;
@useResult
$Res call({
 String id, String label, String iconKey, int colorValue, bool isRunning
});




}
/// @nodoc
class _$DockAppCopyWithImpl<$Res>
    implements $DockAppCopyWith<$Res> {
  _$DockAppCopyWithImpl(this._self, this._then);

  final DockApp _self;
  final $Res Function(DockApp) _then;

/// Create a copy of DockApp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? iconKey = null,Object? colorValue = null,Object? isRunning = null,}) {
  return _then(DockApp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DockApp].
extension DockAppPatterns on DockApp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DockApp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DockApp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DockApp value)  $default,){
final _that = this;
switch (_that) {
case _DockApp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DockApp value)?  $default,){
final _that = this;
switch (_that) {
case _DockApp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String iconKey,  int colorValue,  bool isRunning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DockApp() when $default != null:
return $default(_that.id,_that.label,_that.iconKey,_that.colorValue,_that.isRunning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String iconKey,  int colorValue,  bool isRunning)  $default,) {final _that = this;
switch (_that) {
case _DockApp():
return $default(_that.id,_that.label,_that.iconKey,_that.colorValue,_that.isRunning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String iconKey,  int colorValue,  bool isRunning)?  $default,) {final _that = this;
switch (_that) {
case _DockApp() when $default != null:
return $default(_that.id,_that.label,_that.iconKey,_that.colorValue,_that.isRunning);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DockApp implements DockApp {
  const _DockApp({required this.id, required this.label, required this.iconKey, required this.colorValue, this.isRunning = false});
  factory _DockApp.fromJson(Map<String, dynamic> json) => _$DockAppFromJson(json);

@override final  String id;
@override final  String label;
@override final  String iconKey;
@override final  int colorValue;
@override@JsonKey() final  bool isRunning;

/// Create a copy of DockApp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DockAppCopyWith<_DockApp> get copyWith => __$DockAppCopyWithImpl<_DockApp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DockAppToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DockApp&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.isRunning, isRunning) || other.isRunning == isRunning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,iconKey,colorValue,isRunning);
}

@override
String toString() {
    return 'DockApp(id: $id, label: $label, iconKey: $iconKey, colorValue: $colorValue, isRunning: $isRunning)';
}


}

/// @nodoc
abstract mixin class _$DockAppCopyWith<$Res> implements $DockAppCopyWith<$Res> {
  factory _$DockAppCopyWith(_DockApp value, $Res Function(_DockApp) _then) = __$DockAppCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String iconKey, int colorValue, bool isRunning
});




}
/// @nodoc
class __$DockAppCopyWithImpl<$Res>
    implements _$DockAppCopyWith<$Res> {
  __$DockAppCopyWithImpl(this._self, this._then);

  final _DockApp _self;
  final $Res Function(_DockApp) _then;

/// Create a copy of DockApp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? iconKey = null,Object? colorValue = null,Object? isRunning = null,}) {
  return _then(_DockApp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
