// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crossroad.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Crossroad {

 String get id;// 교차로 식별자 (crsrdId)
 String get name;// 교차로명 (crsrdNm)
 double get lat;// 위도
 double get lng;
/// Create a copy of Crossroad
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrossroadCopyWith<Crossroad> get copyWith => _$CrossroadCopyWithImpl<Crossroad>(this as Crossroad, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Crossroad&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,lat,lng);

@override
String toString() {
  return 'Crossroad(id: $id, name: $name, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class $CrossroadCopyWith<$Res>  {
  factory $CrossroadCopyWith(Crossroad value, $Res Function(Crossroad) _then) = _$CrossroadCopyWithImpl;
@useResult
$Res call({
 String id, String name, double lat, double lng
});




}
/// @nodoc
class _$CrossroadCopyWithImpl<$Res>
    implements $CrossroadCopyWith<$Res> {
  _$CrossroadCopyWithImpl(this._self, this._then);

  final Crossroad _self;
  final $Res Function(Crossroad) _then;

/// Create a copy of Crossroad
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? lat = null,Object? lng = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Crossroad].
extension CrossroadPatterns on Crossroad {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Crossroad value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Crossroad() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Crossroad value)  $default,){
final _that = this;
switch (_that) {
case _Crossroad():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Crossroad value)?  $default,){
final _that = this;
switch (_that) {
case _Crossroad() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Crossroad() when $default != null:
return $default(_that.id,_that.name,_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _Crossroad():
return $default(_that.id,_that.name,_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _Crossroad() when $default != null:
return $default(_that.id,_that.name,_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc


class _Crossroad implements Crossroad {
  const _Crossroad({required this.id, required this.name, required this.lat, required this.lng});
  

@override final  String id;
// 교차로 식별자 (crsrdId)
@override final  String name;
// 교차로명 (crsrdNm)
@override final  double lat;
// 위도
@override final  double lng;

/// Create a copy of Crossroad
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrossroadCopyWith<_Crossroad> get copyWith => __$CrossroadCopyWithImpl<_Crossroad>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Crossroad&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,lat,lng);

@override
String toString() {
  return 'Crossroad(id: $id, name: $name, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$CrossroadCopyWith<$Res> implements $CrossroadCopyWith<$Res> {
  factory _$CrossroadCopyWith(_Crossroad value, $Res Function(_Crossroad) _then) = __$CrossroadCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double lat, double lng
});




}
/// @nodoc
class __$CrossroadCopyWithImpl<$Res>
    implements _$CrossroadCopyWith<$Res> {
  __$CrossroadCopyWithImpl(this._self, this._then);

  final _Crossroad _self;
  final $Res Function(_Crossroad) _then;

/// Create a copy of Crossroad
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? lat = null,Object? lng = null,}) {
  return _then(_Crossroad(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
