import 'package:freezed_annotation/freezed_annotation.dart';

part 'crossroad_map_model.freezed.dart';
part 'crossroad_map_model.g.dart';

@freezed
abstract class CrossroadMapModel with _$CrossroadMapModel {
  const factory CrossroadMapModel({
    @JsonKey(name: 'crsrdId') required String crsrdId,
    @JsonKey(name: 'crsrdNm') required String crsrdNm,
    @JsonKey(name: 'stdgCd') required String stdgCd,
    @JsonKey(name: 'lclgvNm') required String lclgvNm,
    @JsonKey(name: 'mapCtptIntLat') required double mapCtptIntLat,
    @JsonKey(name: 'mapCtptIntLot') required double mapCtptIntLot,
    @JsonKey(name: 'lmtSpd') required int lmtSpd,
  }) = _CrossroadMapModel;

  factory CrossroadMapModel.fromJson(Map<String, dynamic> json) =>
      _$CrossroadMapModelFromJson(json);
}
