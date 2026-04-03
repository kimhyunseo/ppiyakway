// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signal_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignalState {

 String get crossroadId; String get direction;// 8방향 기준 (예: nt, ne ...)
 int get pedestrianRemaining;// 보행 잔여시간 (초)
 String get pedestrianStatus;// 상태명 (예: '녹색', '적색')
 DateTime get fetchedAt;
/// Create a copy of SignalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignalStateCopyWith<SignalState> get copyWith => _$SignalStateCopyWithImpl<SignalState>(this as SignalState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignalState&&(identical(other.crossroadId, crossroadId) || other.crossroadId == crossroadId)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.pedestrianRemaining, pedestrianRemaining) || other.pedestrianRemaining == pedestrianRemaining)&&(identical(other.pedestrianStatus, pedestrianStatus) || other.pedestrianStatus == pedestrianStatus)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt));
}


@override
int get hashCode => Object.hash(runtimeType,crossroadId,direction,pedestrianRemaining,pedestrianStatus,fetchedAt);

@override
String toString() {
  return 'SignalState(crossroadId: $crossroadId, direction: $direction, pedestrianRemaining: $pedestrianRemaining, pedestrianStatus: $pedestrianStatus, fetchedAt: $fetchedAt)';
}


}

/// @nodoc
abstract mixin class $SignalStateCopyWith<$Res>  {
  factory $SignalStateCopyWith(SignalState value, $Res Function(SignalState) _then) = _$SignalStateCopyWithImpl;
@useResult
$Res call({
 String crossroadId, String direction, int pedestrianRemaining, String pedestrianStatus, DateTime fetchedAt
});




}
/// @nodoc
class _$SignalStateCopyWithImpl<$Res>
    implements $SignalStateCopyWith<$Res> {
  _$SignalStateCopyWithImpl(this._self, this._then);

  final SignalState _self;
  final $Res Function(SignalState) _then;

/// Create a copy of SignalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? crossroadId = null,Object? direction = null,Object? pedestrianRemaining = null,Object? pedestrianStatus = null,Object? fetchedAt = null,}) {
  return _then(_self.copyWith(
crossroadId: null == crossroadId ? _self.crossroadId : crossroadId // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,pedestrianRemaining: null == pedestrianRemaining ? _self.pedestrianRemaining : pedestrianRemaining // ignore: cast_nullable_to_non_nullable
as int,pedestrianStatus: null == pedestrianStatus ? _self.pedestrianStatus : pedestrianStatus // ignore: cast_nullable_to_non_nullable
as String,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SignalState].
extension SignalStatePatterns on SignalState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignalState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignalState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignalState value)  $default,){
final _that = this;
switch (_that) {
case _SignalState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignalState value)?  $default,){
final _that = this;
switch (_that) {
case _SignalState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String crossroadId,  String direction,  int pedestrianRemaining,  String pedestrianStatus,  DateTime fetchedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignalState() when $default != null:
return $default(_that.crossroadId,_that.direction,_that.pedestrianRemaining,_that.pedestrianStatus,_that.fetchedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String crossroadId,  String direction,  int pedestrianRemaining,  String pedestrianStatus,  DateTime fetchedAt)  $default,) {final _that = this;
switch (_that) {
case _SignalState():
return $default(_that.crossroadId,_that.direction,_that.pedestrianRemaining,_that.pedestrianStatus,_that.fetchedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String crossroadId,  String direction,  int pedestrianRemaining,  String pedestrianStatus,  DateTime fetchedAt)?  $default,) {final _that = this;
switch (_that) {
case _SignalState() when $default != null:
return $default(_that.crossroadId,_that.direction,_that.pedestrianRemaining,_that.pedestrianStatus,_that.fetchedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SignalState implements SignalState {
  const _SignalState({required this.crossroadId, required this.direction, required this.pedestrianRemaining, required this.pedestrianStatus, required this.fetchedAt});
  

@override final  String crossroadId;
@override final  String direction;
// 8방향 기준 (예: nt, ne ...)
@override final  int pedestrianRemaining;
// 보행 잔여시간 (초)
@override final  String pedestrianStatus;
// 상태명 (예: '녹색', '적색')
@override final  DateTime fetchedAt;

/// Create a copy of SignalState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignalStateCopyWith<_SignalState> get copyWith => __$SignalStateCopyWithImpl<_SignalState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignalState&&(identical(other.crossroadId, crossroadId) || other.crossroadId == crossroadId)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.pedestrianRemaining, pedestrianRemaining) || other.pedestrianRemaining == pedestrianRemaining)&&(identical(other.pedestrianStatus, pedestrianStatus) || other.pedestrianStatus == pedestrianStatus)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt));
}


@override
int get hashCode => Object.hash(runtimeType,crossroadId,direction,pedestrianRemaining,pedestrianStatus,fetchedAt);

@override
String toString() {
  return 'SignalState(crossroadId: $crossroadId, direction: $direction, pedestrianRemaining: $pedestrianRemaining, pedestrianStatus: $pedestrianStatus, fetchedAt: $fetchedAt)';
}


}

/// @nodoc
abstract mixin class _$SignalStateCopyWith<$Res> implements $SignalStateCopyWith<$Res> {
  factory _$SignalStateCopyWith(_SignalState value, $Res Function(_SignalState) _then) = __$SignalStateCopyWithImpl;
@override @useResult
$Res call({
 String crossroadId, String direction, int pedestrianRemaining, String pedestrianStatus, DateTime fetchedAt
});




}
/// @nodoc
class __$SignalStateCopyWithImpl<$Res>
    implements _$SignalStateCopyWith<$Res> {
  __$SignalStateCopyWithImpl(this._self, this._then);

  final _SignalState _self;
  final $Res Function(_SignalState) _then;

/// Create a copy of SignalState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? crossroadId = null,Object? direction = null,Object? pedestrianRemaining = null,Object? pedestrianStatus = null,Object? fetchedAt = null,}) {
  return _then(_SignalState(
crossroadId: null == crossroadId ? _self.crossroadId : crossroadId // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,pedestrianRemaining: null == pedestrianRemaining ? _self.pedestrianRemaining : pedestrianRemaining // ignore: cast_nullable_to_non_nullable
as int,pedestrianStatus: null == pedestrianStatus ? _self.pedestrianStatus : pedestrianStatus // ignore: cast_nullable_to_non_nullable
as String,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
