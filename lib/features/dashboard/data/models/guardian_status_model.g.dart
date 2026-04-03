// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guardian_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GuardianStatusModel _$GuardianStatusModelFromJson(Map<String, dynamic> json) =>
    _GuardianStatusModel(
      childId: json['childId'] as String,
      childName: json['childName'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      riskLevel: (json['riskLevel'] as num).toDouble(),
      currentStatus: json['currentStatus'] as String,
      isMoving: json['isMoving'] as bool,
      batteryLevel: (json['batteryLevel'] as num).toInt(),
      lastUpdatedAt: DateTime.parse(json['lastUpdatedAt'] as String),
      currentCrossroadName: json['currentCrossroadName'] as String?,
      signalRemainingSeconds: (json['signalRemainingSeconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GuardianStatusModelToJson(
  _GuardianStatusModel instance,
) => <String, dynamic>{
  'childId': instance.childId,
  'childName': instance.childName,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'riskLevel': instance.riskLevel,
  'currentStatus': instance.currentStatus,
  'isMoving': instance.isMoving,
  'batteryLevel': instance.batteryLevel,
  'lastUpdatedAt': instance.lastUpdatedAt.toIso8601String(),
  'currentCrossroadName': instance.currentCrossroadName,
  'signalRemainingSeconds': instance.signalRemainingSeconds,
};
