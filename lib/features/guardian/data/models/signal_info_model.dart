import 'package:freezed_annotation/freezed_annotation.dart';

part 'signal_info_model.freezed.dart';
part 'signal_info_model.g.dart';

@freezed
abstract class SignalInfoModel with _$SignalInfoModel {
  const factory SignalInfoModel({
    @JsonKey(name: 'crsrdId') required String crsrdId,
    @JsonKey(name: 'ntPdsgRmndCs') int? ntPdsgRmndCs,
    @JsonKey(name: 'ntPdsgSttsNm') String? ntPdsgSttsNm,
    @JsonKey(name: 'etPdsgRmndCs') int? etPdsgRmndCs,
    @JsonKey(name: 'etPdsgSttsNm') String? etPdsgSttsNm,
    @JsonKey(name: 'stPdsgRmndCs') int? stPdsgRmndCs,
    @JsonKey(name: 'stPdsgSttsNm') String? stPdsgSttsNm,
    @JsonKey(name: 'wtPdsgRmndCs') int? wtPdsgRmndCs,
    @JsonKey(name: 'wtPdsgSttsNm') String? wtPdsgSttsNm,
    @JsonKey(name: 'nePdsgRmndCs') int? nePdsgRmndCs,
    @JsonKey(name: 'nePdsgSttsNm') String? nePdsgSttsNm,
    @JsonKey(name: 'nwPdsgRmndCs') int? nwPdsgRmndCs,
    @JsonKey(name: 'nwPdsgSttsNm') String? nwPdsgSttsNm,
    @JsonKey(name: 'sePdsgRmndCs') int? sePdsgRmndCs,
    @JsonKey(name: 'sePdsgSttsNm') String? sePdsgSttsNm,
    @JsonKey(name: 'swPdsgRmndCs') int? swPdsgRmndCs,
    @JsonKey(name: 'swPdsgSttsNm') String? swPdsgSttsNm,
  }) = _SignalInfoModel;

  factory SignalInfoModel.fromJson(Map<String, dynamic> json) =>
      _$SignalInfoModelFromJson(json);
}
