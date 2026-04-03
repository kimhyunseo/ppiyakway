// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crossroad_map_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrossroadMapModel {

@JsonKey(name: 'crsrdId') String get crsrdId;@JsonKey(name: 'crsrdNm') String get crsrdNm;@JsonKey(name: 'stdgCd') String get stdgCd;@JsonKey(name: 'lclgvNm') String get lclgvNm;@JsonKey(name: 'mapCtptIntLat') double get mapCtptIntLat;@JsonKey(name: 'mapCtptIntLot') double get mapCtptIntLot;@JsonKey(name: 'lmtSpd') int get lmtSpd;
/// Create a copy of CrossroadMapModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrossroadMapModelCopyWith<CrossroadMapModel> get copyWith => _$CrossroadMapModelCopyWithImpl<CrossroadMapModel>(this as CrossroadMapModel, _$identity);

  /// Serializes this CrossroadMapModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrossroadMapModel&&(identical(other.crsrdId, crsrdId) || other.crsrdId == crsrdId)&&(identical(other.crsrdNm, crsrdNm) || other.crsrdNm == crsrdNm)&&(identical(other.stdgCd, stdgCd) || other.stdgCd == stdgCd)&&(identical(other.lclgvNm, lclgvNm) || other.lclgvNm == lclgvNm)&&(identical(other.mapCtptIntLat, mapCtptIntLat) || other.mapCtptIntLat == mapCtptIntLat)&&(identical(other.mapCtptIntLot, mapCtptIntLot) || other.mapCtptIntLot == mapCtptIntLot)&&(identical(other.lmtSpd, lmtSpd) || other.lmtSpd == lmtSpd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,crsrdId,crsrdNm,stdgCd,lclgvNm,mapCtptIntLat,mapCtptIntLot,lmtSpd);

@override
String toString() {
  return 'CrossroadMapModel(crsrdId: $crsrdId, crsrdNm: $crsrdNm, stdgCd: $stdgCd, lclgvNm: $lclgvNm, mapCtptIntLat: $mapCtptIntLat, mapCtptIntLot: $mapCtptIntLot, lmtSpd: $lmtSpd)';
}


}

/// @nodoc
abstract mixin class $CrossroadMapModelCopyWith<$Res>  {
  factory $CrossroadMapModelCopyWith(CrossroadMapModel value, $Res Function(CrossroadMapModel) _then) = _$CrossroadMapModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'crsrdId') String crsrdId,@JsonKey(name: 'crsrdNm') String crsrdNm,@JsonKey(name: 'stdgCd') String stdgCd,@JsonKey(name: 'lclgvNm') String lclgvNm,@JsonKey(name: 'mapCtptIntLat') double mapCtptIntLat,@JsonKey(name: 'mapCtptIntLot') double mapCtptIntLot,@JsonKey(name: 'lmtSpd') int lmtSpd
});




}
/// @nodoc
class _$CrossroadMapModelCopyWithImpl<$Res>
    implements $CrossroadMapModelCopyWith<$Res> {
  _$CrossroadMapModelCopyWithImpl(this._self, this._then);

  final CrossroadMapModel _self;
  final $Res Function(CrossroadMapModel) _then;

/// Create a copy of CrossroadMapModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? crsrdId = null,Object? crsrdNm = null,Object? stdgCd = null,Object? lclgvNm = null,Object? mapCtptIntLat = null,Object? mapCtptIntLot = null,Object? lmtSpd = null,}) {
  return _then(_self.copyWith(
crsrdId: null == crsrdId ? _self.crsrdId : crsrdId // ignore: cast_nullable_to_non_nullable
as String,crsrdNm: null == crsrdNm ? _self.crsrdNm : crsrdNm // ignore: cast_nullable_to_non_nullable
as String,stdgCd: null == stdgCd ? _self.stdgCd : stdgCd // ignore: cast_nullable_to_non_nullable
as String,lclgvNm: null == lclgvNm ? _self.lclgvNm : lclgvNm // ignore: cast_nullable_to_non_nullable
as String,mapCtptIntLat: null == mapCtptIntLat ? _self.mapCtptIntLat : mapCtptIntLat // ignore: cast_nullable_to_non_nullable
as double,mapCtptIntLot: null == mapCtptIntLot ? _self.mapCtptIntLot : mapCtptIntLot // ignore: cast_nullable_to_non_nullable
as double,lmtSpd: null == lmtSpd ? _self.lmtSpd : lmtSpd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CrossroadMapModel].
extension CrossroadMapModelPatterns on CrossroadMapModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrossroadMapModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrossroadMapModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrossroadMapModel value)  $default,){
final _that = this;
switch (_that) {
case _CrossroadMapModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrossroadMapModel value)?  $default,){
final _that = this;
switch (_that) {
case _CrossroadMapModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'crsrdId')  String crsrdId, @JsonKey(name: 'crsrdNm')  String crsrdNm, @JsonKey(name: 'stdgCd')  String stdgCd, @JsonKey(name: 'lclgvNm')  String lclgvNm, @JsonKey(name: 'mapCtptIntLat')  double mapCtptIntLat, @JsonKey(name: 'mapCtptIntLot')  double mapCtptIntLot, @JsonKey(name: 'lmtSpd')  int lmtSpd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrossroadMapModel() when $default != null:
return $default(_that.crsrdId,_that.crsrdNm,_that.stdgCd,_that.lclgvNm,_that.mapCtptIntLat,_that.mapCtptIntLot,_that.lmtSpd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'crsrdId')  String crsrdId, @JsonKey(name: 'crsrdNm')  String crsrdNm, @JsonKey(name: 'stdgCd')  String stdgCd, @JsonKey(name: 'lclgvNm')  String lclgvNm, @JsonKey(name: 'mapCtptIntLat')  double mapCtptIntLat, @JsonKey(name: 'mapCtptIntLot')  double mapCtptIntLot, @JsonKey(name: 'lmtSpd')  int lmtSpd)  $default,) {final _that = this;
switch (_that) {
case _CrossroadMapModel():
return $default(_that.crsrdId,_that.crsrdNm,_that.stdgCd,_that.lclgvNm,_that.mapCtptIntLat,_that.mapCtptIntLot,_that.lmtSpd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'crsrdId')  String crsrdId, @JsonKey(name: 'crsrdNm')  String crsrdNm, @JsonKey(name: 'stdgCd')  String stdgCd, @JsonKey(name: 'lclgvNm')  String lclgvNm, @JsonKey(name: 'mapCtptIntLat')  double mapCtptIntLat, @JsonKey(name: 'mapCtptIntLot')  double mapCtptIntLot, @JsonKey(name: 'lmtSpd')  int lmtSpd)?  $default,) {final _that = this;
switch (_that) {
case _CrossroadMapModel() when $default != null:
return $default(_that.crsrdId,_that.crsrdNm,_that.stdgCd,_that.lclgvNm,_that.mapCtptIntLat,_that.mapCtptIntLot,_that.lmtSpd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrossroadMapModel implements CrossroadMapModel {
  const _CrossroadMapModel({@JsonKey(name: 'crsrdId') required this.crsrdId, @JsonKey(name: 'crsrdNm') required this.crsrdNm, @JsonKey(name: 'stdgCd') required this.stdgCd, @JsonKey(name: 'lclgvNm') required this.lclgvNm, @JsonKey(name: 'mapCtptIntLat') required this.mapCtptIntLat, @JsonKey(name: 'mapCtptIntLot') required this.mapCtptIntLot, @JsonKey(name: 'lmtSpd') required this.lmtSpd});
  factory _CrossroadMapModel.fromJson(Map<String, dynamic> json) => _$CrossroadMapModelFromJson(json);

@override@JsonKey(name: 'crsrdId') final  String crsrdId;
@override@JsonKey(name: 'crsrdNm') final  String crsrdNm;
@override@JsonKey(name: 'stdgCd') final  String stdgCd;
@override@JsonKey(name: 'lclgvNm') final  String lclgvNm;
@override@JsonKey(name: 'mapCtptIntLat') final  double mapCtptIntLat;
@override@JsonKey(name: 'mapCtptIntLot') final  double mapCtptIntLot;
@override@JsonKey(name: 'lmtSpd') final  int lmtSpd;

/// Create a copy of CrossroadMapModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrossroadMapModelCopyWith<_CrossroadMapModel> get copyWith => __$CrossroadMapModelCopyWithImpl<_CrossroadMapModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrossroadMapModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrossroadMapModel&&(identical(other.crsrdId, crsrdId) || other.crsrdId == crsrdId)&&(identical(other.crsrdNm, crsrdNm) || other.crsrdNm == crsrdNm)&&(identical(other.stdgCd, stdgCd) || other.stdgCd == stdgCd)&&(identical(other.lclgvNm, lclgvNm) || other.lclgvNm == lclgvNm)&&(identical(other.mapCtptIntLat, mapCtptIntLat) || other.mapCtptIntLat == mapCtptIntLat)&&(identical(other.mapCtptIntLot, mapCtptIntLot) || other.mapCtptIntLot == mapCtptIntLot)&&(identical(other.lmtSpd, lmtSpd) || other.lmtSpd == lmtSpd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,crsrdId,crsrdNm,stdgCd,lclgvNm,mapCtptIntLat,mapCtptIntLot,lmtSpd);

@override
String toString() {
  return 'CrossroadMapModel(crsrdId: $crsrdId, crsrdNm: $crsrdNm, stdgCd: $stdgCd, lclgvNm: $lclgvNm, mapCtptIntLat: $mapCtptIntLat, mapCtptIntLot: $mapCtptIntLot, lmtSpd: $lmtSpd)';
}


}

/// @nodoc
abstract mixin class _$CrossroadMapModelCopyWith<$Res> implements $CrossroadMapModelCopyWith<$Res> {
  factory _$CrossroadMapModelCopyWith(_CrossroadMapModel value, $Res Function(_CrossroadMapModel) _then) = __$CrossroadMapModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'crsrdId') String crsrdId,@JsonKey(name: 'crsrdNm') String crsrdNm,@JsonKey(name: 'stdgCd') String stdgCd,@JsonKey(name: 'lclgvNm') String lclgvNm,@JsonKey(name: 'mapCtptIntLat') double mapCtptIntLat,@JsonKey(name: 'mapCtptIntLot') double mapCtptIntLot,@JsonKey(name: 'lmtSpd') int lmtSpd
});




}
/// @nodoc
class __$CrossroadMapModelCopyWithImpl<$Res>
    implements _$CrossroadMapModelCopyWith<$Res> {
  __$CrossroadMapModelCopyWithImpl(this._self, this._then);

  final _CrossroadMapModel _self;
  final $Res Function(_CrossroadMapModel) _then;

/// Create a copy of CrossroadMapModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? crsrdId = null,Object? crsrdNm = null,Object? stdgCd = null,Object? lclgvNm = null,Object? mapCtptIntLat = null,Object? mapCtptIntLot = null,Object? lmtSpd = null,}) {
  return _then(_CrossroadMapModel(
crsrdId: null == crsrdId ? _self.crsrdId : crsrdId // ignore: cast_nullable_to_non_nullable
as String,crsrdNm: null == crsrdNm ? _self.crsrdNm : crsrdNm // ignore: cast_nullable_to_non_nullable
as String,stdgCd: null == stdgCd ? _self.stdgCd : stdgCd // ignore: cast_nullable_to_non_nullable
as String,lclgvNm: null == lclgvNm ? _self.lclgvNm : lclgvNm // ignore: cast_nullable_to_non_nullable
as String,mapCtptIntLat: null == mapCtptIntLat ? _self.mapCtptIntLat : mapCtptIntLat // ignore: cast_nullable_to_non_nullable
as double,mapCtptIntLot: null == mapCtptIntLot ? _self.mapCtptIntLot : mapCtptIntLot // ignore: cast_nullable_to_non_nullable
as double,lmtSpd: null == lmtSpd ? _self.lmtSpd : lmtSpd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
