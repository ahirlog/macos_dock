// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dock_drag_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DockDragState {

/// Id of the app being dragged, `null` when idle.
 String? get draggingId;/// Insertion index (in the list *without* the dragged app) while the
/// pointer is over the dock, otherwise `null`.
 int? get targetIndex;/// Pointer is far enough from the dock that releasing removes the app.
 bool get willRemove;
/// Create a copy of DockDragState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DockDragStateCopyWith<DockDragState> get copyWith => _$DockDragStateCopyWithImpl<DockDragState>(this as DockDragState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DockDragState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DockDragState&&(identical(other.draggingId, _this.draggingId) || other.draggingId == _this.draggingId)&&(identical(other.targetIndex, _this.targetIndex) || other.targetIndex == _this.targetIndex)&&(identical(other.willRemove, _this.willRemove) || other.willRemove == _this.willRemove));
}


@override
int get hashCode {
  final _this = this as DockDragState;
  return Object.hash(runtimeType,_this.draggingId,_this.targetIndex,_this.willRemove);
}

@override
String toString() {
  final _this = this as DockDragState;
  return 'DockDragState(draggingId: ${_this.draggingId}, targetIndex: ${_this.targetIndex}, willRemove: ${_this.willRemove})';
}


}

/// @nodoc
abstract mixin class $DockDragStateCopyWith<$Res>  {
  factory $DockDragStateCopyWith(DockDragState value, $Res Function(DockDragState) _then) = _$DockDragStateCopyWithImpl;
@useResult
$Res call({
 String? draggingId, int? targetIndex, bool willRemove
});




}
/// @nodoc
class _$DockDragStateCopyWithImpl<$Res>
    implements $DockDragStateCopyWith<$Res> {
  _$DockDragStateCopyWithImpl(this._self, this._then);

  final DockDragState _self;
  final $Res Function(DockDragState) _then;

/// Create a copy of DockDragState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draggingId = freezed,Object? targetIndex = freezed,Object? willRemove = null,}) {
  return _then(DockDragState(
draggingId: freezed == draggingId ? _self.draggingId : draggingId // ignore: cast_nullable_to_non_nullable
as String?,targetIndex: freezed == targetIndex ? _self.targetIndex : targetIndex // ignore: cast_nullable_to_non_nullable
as int?,willRemove: null == willRemove ? _self.willRemove : willRemove // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DockDragState].
extension DockDragStatePatterns on DockDragState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DockDragState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DockDragState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DockDragState value)  $default,){
final _that = this;
switch (_that) {
case _DockDragState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DockDragState value)?  $default,){
final _that = this;
switch (_that) {
case _DockDragState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? draggingId,  int? targetIndex,  bool willRemove)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DockDragState() when $default != null:
return $default(_that.draggingId,_that.targetIndex,_that.willRemove);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? draggingId,  int? targetIndex,  bool willRemove)  $default,) {final _that = this;
switch (_that) {
case _DockDragState():
return $default(_that.draggingId,_that.targetIndex,_that.willRemove);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? draggingId,  int? targetIndex,  bool willRemove)?  $default,) {final _that = this;
switch (_that) {
case _DockDragState() when $default != null:
return $default(_that.draggingId,_that.targetIndex,_that.willRemove);case _:
  return null;

}
}

}

/// @nodoc


class _DockDragState extends DockDragState {
  const _DockDragState({this.draggingId, this.targetIndex, this.willRemove = false}): super._();
  

/// Id of the app being dragged, `null` when idle.
@override final  String? draggingId;
/// Insertion index (in the list *without* the dragged app) while the
/// pointer is over the dock, otherwise `null`.
@override final  int? targetIndex;
/// Pointer is far enough from the dock that releasing removes the app.
@override@JsonKey() final  bool willRemove;

/// Create a copy of DockDragState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DockDragStateCopyWith<_DockDragState> get copyWith => __$DockDragStateCopyWithImpl<_DockDragState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DockDragState&&(identical(other.draggingId, draggingId) || other.draggingId == draggingId)&&(identical(other.targetIndex, targetIndex) || other.targetIndex == targetIndex)&&(identical(other.willRemove, willRemove) || other.willRemove == willRemove));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draggingId,targetIndex,willRemove);
}

@override
String toString() {
    return 'DockDragState(draggingId: $draggingId, targetIndex: $targetIndex, willRemove: $willRemove)';
}


}

/// @nodoc
abstract mixin class _$DockDragStateCopyWith<$Res> implements $DockDragStateCopyWith<$Res> {
  factory _$DockDragStateCopyWith(_DockDragState value, $Res Function(_DockDragState) _then) = __$DockDragStateCopyWithImpl;
@override @useResult
$Res call({
 String? draggingId, int? targetIndex, bool willRemove
});




}
/// @nodoc
class __$DockDragStateCopyWithImpl<$Res>
    implements _$DockDragStateCopyWith<$Res> {
  __$DockDragStateCopyWithImpl(this._self, this._then);

  final _DockDragState _self;
  final $Res Function(_DockDragState) _then;

/// Create a copy of DockDragState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draggingId = freezed,Object? targetIndex = freezed,Object? willRemove = null,}) {
  return _then(_DockDragState(
draggingId: freezed == draggingId ? _self.draggingId : draggingId // ignore: cast_nullable_to_non_nullable
as String?,targetIndex: freezed == targetIndex ? _self.targetIndex : targetIndex // ignore: cast_nullable_to_non_nullable
as int?,willRemove: null == willRemove ? _self.willRemove : willRemove // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
