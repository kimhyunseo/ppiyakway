// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crossroad_map_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CrossroadMapModel _$CrossroadMapModelFromJson(Map<String, dynamic> json) =>
    _CrossroadMapModel(
      crsrdId: json['crsrdId'] as String,
      crsrdNm: json['crsrdNm'] as String,
      stdgCd: json['stdgCd'] as String,
      lclgvNm: json['lclgvNm'] as String,
      mapCtptIntLat: (json['mapCtptIntLat'] as num).toDouble(),
      mapCtptIntLot: (json['mapCtptIntLot'] as num).toDouble(),
      lmtSpd: (json['lmtSpd'] as num).toInt(),
    );

Map<String, dynamic> _$CrossroadMapModelToJson(_CrossroadMapModel instance) =>
    <String, dynamic>{
      'crsrdId': instance.crsrdId,
      'crsrdNm': instance.crsrdNm,
      'stdgCd': instance.stdgCd,
      'lclgvNm': instance.lclgvNm,
      'mapCtptIntLat': instance.mapCtptIntLat,
      'mapCtptIntLot': instance.mapCtptIntLot,
      'lmtSpd': instance.lmtSpd,
    };
