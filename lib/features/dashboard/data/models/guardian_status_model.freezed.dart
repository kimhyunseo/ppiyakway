// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guardian_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuardianStatusModel {

 String get childId; String get childName; double get latitude; double get longitude; double get riskLevel;// 0.0 ~ 1.0 (현재 위험도)
 String get currentStatus;// '정상', '횡단보도 대기', '위험' 등
 bool get isMoving;// 이동 여부
 int get batteryLevel;// 자녀 기기 배터리
 DateTime get lastUpdatedAt; String? get currentCrossroadName;// 현재 위치한 교차로명
 int? get signalRemainingSeconds;
/// Create a copy of GuardianStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuardianStatusModelCopyWith<GuardianStatusModel> get copyWith => _$GuardianStatusModelCopyWithImpl<GuardianStatusModel>(this as GuardianStatusModel, _$identity);

  /// Serializes this GuardianStatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuardianStatusModel&&(identical(other.childId, childId) || other.childId == childId)&&(identical(other.childName, childName) || other.childName == childName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&(identical(other.isMoving, isMoving) || other.isMoving == isMoving)&&(identical(other.batteryLevel, batteryLevel) || other.batteryLevel == batteryLevel)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt)&&(identical(other.currentCrossroadName, currentCrossroadName) || other.currentCrossroadName == currentCrossroadName)&&(identical(other.signalRemainingSeconds, signalRemainingSeconds) || other.signalRemainingSeconds == signalRemainingSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,childId,childName,latitude,longitude,riskLevel,currentStatus,isMoving,batteryLevel,lastUpdatedAt,currentCrossroadName,signalRemainingSeconds);

@override
String toString() {
  return 'GuardianStatusModel(childId: $childId, childName: $childName, latitude: $latitude, longitude: $longitude, riskLevel: $riskLevel, currentStatus: $currentStatus, isMoving: $isMoving, batteryLevel: $batteryLevel, lastUpdatedAt: $lastUpdatedAt, currentCrossroadName: $currentCrossroadName, signalRemainingSeconds: $signalRemainingSeconds)';
}


}

/// @nodoc
abstract mixin class $GuardianStatusModelCopyWith<$Res>  {
  factory $GuardianStatusModelCopyWith(GuardianStatusModel value, $Res Function(GuardianStatusModel) _then) = _$GuardianStatusModelCopyWithImpl;
@useResult
$Res call({
 String childId, String childName, double latitude, double longitude, double riskLevel, String currentStatus, bool isMoving, int batteryLevel, DateTime lastUpdatedAt, String? currentCrossroadName, int? signalRemainingSeconds
});




}
/// @nodoc
class _$GuardianStatusModelCopyWithImpl<$Res>
    implements $GuardianStatusModelCopyWith<$Res> {
  _$GuardianStatusModelCopyWithImpl(this._self, this._then);

  final GuardianStatusModel _self;
  final $Res Function(GuardianStatusModel) _then;

/// Create a copy of GuardianStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? childId = null,Object? childName = null,Object? latitude = null,Object? longitude = null,Object? riskLevel = null,Object? currentStatus = null,Object? isMoving = null,Object? batteryLevel = null,Object? lastUpdatedAt = null,Object? currentCrossroadName = freezed,Object? signalRemainingSeconds = freezed,}) {
  return _then(_self.copyWith(
childId: null == childId ? _self.childId : childId // ignore: cast_nullable_to_non_nullable
as String,childName: null == childName ? _self.childName : childName // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as double,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as String,isMoving: null == isMoving ? _self.isMoving : isMoving // ignore: cast_nullable_to_non_nullable
as bool,batteryLevel: null == batteryLevel ? _self.batteryLevel : batteryLevel // ignore: cast_nullable_to_non_nullable
as int,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,currentCrossroadName: freezed == currentCrossroadName ? _self.currentCrossroadName : currentCrossroadName // ignore: cast_nullable_to_non_nullable
as String?,signalRemainingSeconds: freezed == signalRemainingSeconds ? _self.signalRemainingSeconds : signalRemainingSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuardianStatusModel].
extension GuardianStatusModelPatterns on GuardianStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuardianStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuardianStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuardianStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _GuardianStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuardianStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _GuardianStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String childId,  String childName,  double latitude,  double longitude,  double riskLevel,  String currentStatus,  bool isMoving,  int batteryLevel,  DateTime lastUpdatedAt,  String? currentCrossroadName,  int? signalRemainingSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuardianStatusModel() when $default != null:
return $default(_that.childId,_that.childName,_that.latitude,_that.longitude,_that.riskLevel,_that.currentStatus,_that.isMoving,_that.batteryLevel,_that.lastUpdatedAt,_that.currentCrossroadName,_that.signalRemainingSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String childId,  String childName,  double latitude,  double longitude,  double riskLevel,  String currentStatus,  bool isMoving,  int batteryLevel,  DateTime lastUpdatedAt,  String? currentCrossroadName,  int? signalRemainingSeconds)  $default,) {final _that = this;
switch (_that) {
case _GuardianStatusModel():
return $default(_that.childId,_that.childName,_that.latitude,_that.longitude,_that.riskLevel,_that.currentStatus,_that.isMoving,_that.batteryLevel,_that.lastUpdatedAt,_that.currentCrossroadName,_that.signalRemainingSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String childId,  String childName,  double latitude,  double longitude,  double riskLevel,  String currentStatus,  bool isMoving,  int batteryLevel,  DateTime lastUpdatedAt,  String? currentCrossroadName,  int? signalRemainingSeconds)?  $default,) {final _that = this;
switch (_that) {
case _GuardianStatusModel() when $default != null:
return $default(_that.childId,_that.childName,_that.latitude,_that.longitude,_that.riskLevel,_that.currentStatus,_that.isMoving,_that.batteryLevel,_that.lastUpdatedAt,_that.currentCrossroadName,_that.signalRemainingSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuardianStatusModel implements GuardianStatusModel {
  const _GuardianStatusModel({required this.childId, required this.childName, required this.latitude, required this.longitude, required this.riskLevel, required this.currentStatus, required this.isMoving, required this.batteryLevel, required this.lastUpdatedAt, this.currentCrossroadName, this.signalRemainingSeconds});
  factory _GuardianStatusModel.fromJson(Map<String, dynamic> json) => _$GuardianStatusModelFromJson(json);

@override final  String childId;
@override final  String childName;
@override final  double latitude;
@override final  double longitude;
@override final  double riskLevel;
// 0.0 ~ 1.0 (현재 위험도)
@override final  String currentStatus;
// '정상', '횡단보도 대기', '위험' 등
@override final  bool isMoving;
// 이동 여부
@override final  int batteryLevel;
// 자녀 기기 배터리
@override final  DateTime lastUpdatedAt;
@override final  String? currentCrossroadName;
// 현재 위치한 교차로명
@override final  int? signalRemainingSeconds;

/// Create a copy of GuardianStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuardianStatusModelCopyWith<_GuardianStatusModel> get copyWith => __$GuardianStatusModelCopyWithImpl<_GuardianStatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuardianStatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuardianStatusModel&&(identical(other.childId, childId) || other.childId == childId)&&(identical(other.childName, childName) || other.childName == childName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&(identical(other.isMoving, isMoving) || other.isMoving == isMoving)&&(identical(other.batteryLevel, batteryLevel) || other.batteryLevel == batteryLevel)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt)&&(identical(other.currentCrossroadName, currentCrossroadName) || other.currentCrossroadName == currentCrossroadName)&&(identical(other.signalRemainingSeconds, signalRemainingSeconds) || other.signalRemainingSeconds == signalRemainingSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,childId,childName,latitude,longitude,riskLevel,currentStatus,isMoving,batteryLevel,lastUpdatedAt,currentCrossroadName,signalRemainingSeconds);

@override
String toString() {
  return 'GuardianStatusModel(childId: $childId, childName: $childName, latitude: $latitude, longitude: $longitude, riskLevel: $riskLevel, currentStatus: $currentStatus, isMoving: $isMoving, batteryLevel: $batteryLevel, lastUpdatedAt: $lastUpdatedAt, currentCrossroadName: $currentCrossroadName, signalRemainingSeconds: $signalRemainingSeconds)';
}


}

/// @nodoc
abstract mixin class _$GuardianStatusModelCopyWith<$Res> implements $GuardianStatusModelCopyWith<$Res> {
  factory _$GuardianStatusModelCopyWith(_GuardianStatusModel value, $Res Function(_GuardianStatusModel) _then) = __$GuardianStatusModelCopyWithImpl;
@override @useResult
$Res call({
 String childId, String childName, double latitude, double longitude, double riskLevel, String currentStatus, bool isMoving, int batteryLevel, DateTime lastUpdatedAt, String? currentCrossroadName, int? signalRemainingSeconds
});




}
/// @nodoc
class __$GuardianStatusModelCopyWithImpl<$Res>
    implements _$GuardianStatusModelCopyWith<$Res> {
  __$GuardianStatusModelCopyWithImpl(this._self, this._then);

  final _GuardianStatusModel _self;
  final $Res Function(_GuardianStatusModel) _then;

/// Create a copy of GuardianStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? childId = null,Object? childName = null,Object? latitude = null,Object? longitude = null,Object? riskLevel = null,Object? currentStatus = null,Object? isMoving = null,Object? batteryLevel = null,Object? lastUpdatedAt = null,Object? currentCrossroadName = freezed,Object? signalRemainingSeconds = freezed,}) {
  return _then(_GuardianStatusModel(
childId: null == childId ? _self.childId : childId // ignore: cast_nullable_to_non_nullable
as String,childName: null == childName ? _self.childName : childName // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,riskLevel: null == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as double,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as String,isMoving: null == isMoving ? _self.isMoving : isMoving // ignore: cast_nullable_to_non_nullable
as bool,batteryLevel: null == batteryLevel ? _self.batteryLevel : batteryLevel // ignore: cast_nullable_to_non_nullable
as int,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,currentCrossroadName: freezed == currentCrossroadName ? _self.currentCrossroadName : currentCrossroadName // ignore: cast_nullable_to_non_nullable
as String?,signalRemainingSeconds: freezed == signalRemainingSeconds ? _self.signalRemainingSeconds : signalRemainingSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$SafetyScoreHistory {

 String get day;// '월', '화' 등
 double get score;
/// Create a copy of SafetyScoreHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SafetyScoreHistoryCopyWith<SafetyScoreHistory> get copyWith => _$SafetyScoreHistoryCopyWithImpl<SafetyScoreHistory>(this as SafetyScoreHistory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SafetyScoreHistory&&(identical(other.day, day) || other.day == day)&&(identical(other.score, score) || other.score == score));
}


@override
int get hashCode => Object.hash(runtimeType,day,score);

@override
String toString() {
  return 'SafetyScoreHistory(day: $day, score: $score)';
}


}

/// @nodoc
abstract mixin class $SafetyScoreHistoryCopyWith<$Res>  {
  factory $SafetyScoreHistoryCopyWith(SafetyScoreHistory value, $Res Function(SafetyScoreHistory) _then) = _$SafetyScoreHistoryCopyWithImpl;
@useResult
$Res call({
 String day, double score
});




}
/// @nodoc
class _$SafetyScoreHistoryCopyWithImpl<$Res>
    implements $SafetyScoreHistoryCopyWith<$Res> {
  _$SafetyScoreHistoryCopyWithImpl(this._self, this._then);

  final SafetyScoreHistory _self;
  final $Res Function(SafetyScoreHistory) _then;

/// Create a copy of SafetyScoreHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? score = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SafetyScoreHistory].
extension SafetyScoreHistoryPatterns on SafetyScoreHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SafetyScoreHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SafetyScoreHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SafetyScoreHistory value)  $default,){
final _that = this;
switch (_that) {
case _SafetyScoreHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SafetyScoreHistory value)?  $default,){
final _that = this;
switch (_that) {
case _SafetyScoreHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  double score)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SafetyScoreHistory() when $default != null:
return $default(_that.day,_that.score);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  double score)  $default,) {final _that = this;
switch (_that) {
case _SafetyScoreHistory():
return $default(_that.day,_that.score);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  double score)?  $default,) {final _that = this;
switch (_that) {
case _SafetyScoreHistory() when $default != null:
return $default(_that.day,_that.score);case _:
  return null;

}
}

}

/// @nodoc


class _SafetyScoreHistory implements SafetyScoreHistory {
  const _SafetyScoreHistory({required this.day, required this.score});
  

@override final  String day;
// '월', '화' 등
@override final  double score;

/// Create a copy of SafetyScoreHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SafetyScoreHistoryCopyWith<_SafetyScoreHistory> get copyWith => __$SafetyScoreHistoryCopyWithImpl<_SafetyScoreHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SafetyScoreHistory&&(identical(other.day, day) || other.day == day)&&(identical(other.score, score) || other.score == score));
}


@override
int get hashCode => Object.hash(runtimeType,day,score);

@override
String toString() {
  return 'SafetyScoreHistory(day: $day, score: $score)';
}


}

/// @nodoc
abstract mixin class _$SafetyScoreHistoryCopyWith<$Res> implements $SafetyScoreHistoryCopyWith<$Res> {
  factory _$SafetyScoreHistoryCopyWith(_SafetyScoreHistory value, $Res Function(_SafetyScoreHistory) _then) = __$SafetyScoreHistoryCopyWithImpl;
@override @useResult
$Res call({
 String day, double score
});




}
/// @nodoc
class __$SafetyScoreHistoryCopyWithImpl<$Res>
    implements _$SafetyScoreHistoryCopyWith<$Res> {
  __$SafetyScoreHistoryCopyWithImpl(this._self, this._then);

  final _SafetyScoreHistory _self;
  final $Res Function(_SafetyScoreHistory) _then;

/// Create a copy of SafetyScoreHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? score = null,}) {
  return _then(_SafetyScoreHistory(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
