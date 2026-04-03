import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/guardian_status_model.dart';

part 'guardian_monitor_provider.g.dart';

@riverpod
class GuardianMonitor extends _$GuardianMonitor {
  @override
  Stream<GuardianStatusModel> build() {
    // 실시간 자녀 상태 시뮬레이션 (1초마다 갱신)
    return Stream.periodic(const Duration(seconds: 1), (count) {
      // 0.0 ~ 1.0 사이의 랜덤 위험도 시뮬레이션
      final risk = (count % 20) / 20.0;
      
      return GuardianStatusModel(
        childId: 'child_001',
        childName: '우리 소중한 아이',
        latitude: 37.5665 + (count * 0.0001), // 조금씩 이동
        longitude: 126.9780,
        riskLevel: risk,
        currentStatus: risk >= 0.6 ? '위험 감지!' : (count % 5 == 0 ? '횡단보도 대기 중' : '안전함'),
        isMoving: true,
        batteryLevel: 85 - (count ~/ 10),
        lastUpdatedAt: DateTime.now(),
        currentCrossroadName: '강남역 사거리',
        signalRemainingSeconds: 30 - (count % 30),
      );
    });
  }
}

/// 주간 안전 점수 데이터 (차트용)
@riverpod
List<SafetyScoreHistory> safetyScoreHistory(Ref ref) {
  return [
    const SafetyScoreHistory(day: '월', score: 95),
    const SafetyScoreHistory(day: '화', score: 88),
    const SafetyScoreHistory(day: '수', score: 92),
    const SafetyScoreHistory(day: '목', score: 75), // 위험 상황 발생했던 날
    const SafetyScoreHistory(day: '금', score: 98),
    const SafetyScoreHistory(day: '토', score: 90),
    const SafetyScoreHistory(day: '일', score: 94),
  ];
}
