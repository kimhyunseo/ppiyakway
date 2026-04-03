import 'package:freezed_annotation/freezed_annotation.dart';

part 'guardian_status_model.freezed.dart';
part 'guardian_status_model.g.dart';

@freezed
abstract class GuardianStatusModel with _$GuardianStatusModel {
  const factory GuardianStatusModel({
    required String childId,
    required String childName,
    required double latitude,
    required double longitude,
    required double riskLevel,        // 0.0 ~ 1.0 (현재 위험도)
    required String currentStatus,    // '정상', '횡단보도 대기', '위험' 등
    required bool isMoving,           // 이동 여부
    required int batteryLevel,        // 자녀 기기 배터리
    required DateTime lastUpdatedAt,
    String? currentCrossroadName,     // 현재 위치한 교차로명
    int? signalRemainingSeconds,      // 보행 신호 잔여 시간
  }) = _GuardianStatusModel;

  factory GuardianStatusModel.fromJson(Map<String, dynamic> json) =>
      _$GuardianStatusModelFromJson(json);
}

/// 요일별 안전 점수 모델 (차트용)
@freezed
abstract class SafetyScoreHistory with _$SafetyScoreHistory {
  const factory SafetyScoreHistory({
    required String day,             // '월', '화' 등
    required double score,           // 0 ~ 100
  }) = _SafetyScoreHistory;
}
