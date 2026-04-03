import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/sensors/sensor_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../domain/usecases/calculate_risk_usecase.dart';
import 'location_provider.dart';
import 'signal_timer_notifier.dart';

part 'risk_provider.g.dart';

@riverpod
CalculateRiskUseCase calculateRiskUseCase(Ref ref) =>
    CalculateRiskUseCase();

/// 실시간 위험도 R을 산출하여 상태로 노출하는 Provider
@riverpod
double currentRiskLevel(Ref r) {
  // 1. 실시간 기울기 데이터 (Accelerometer)
  final tiltAngleAsync = r.watch(tiltAngleStreamProvider);
  final tiltAngle = tiltAngleAsync.maybeWhen(
    data: (angle) => angle,
    orElse: () => 0.0,
  );

  // 2. 실시간 이동 속도 데이터 (GPS)
  final positionAsync = r.watch(positionStreamProvider);
  final walkingSpeed = positionAsync.maybeWhen(
    data: (pos) => pos.speed,
    orElse: () => 0.0,
  );

  // 3. 실시간 보행 신호 데이터 (Polling)
  final signalAsync = r.watch(signalTimerProvider);
  final signal = signalAsync.maybeWhen(
    data: (s) => s,
    orElse: () => null,
  );

  // 4. 위험도 산출 유스케이스 실행
  final useCase = r.read(calculateRiskUseCaseProvider);
  
  if (signal == null) return 0.0; // 신호등 정보가 없으면 위험도 0 (지오펜싱 밖)

  return useCase.call(
    tiltAngle: tiltAngle,
    walkingSpeed: walkingSpeed,
    remainingSeconds: signal.pedestrianRemaining,
    isGreen: signal.pedestrianStatus == '녹색',
  );
}

/// 위험 상태 여부 (임계값 0.6) 및 알림 트리거
@riverpod
bool isDangerStatus(Ref ref) {
  final risk = ref.watch(currentRiskLevelProvider);
  final isDanger = risk >= 0.6;

  // 위험 상태로 전환되는 순간에만 알림 발송 (간단한 로그/함수 호출)
  if (isDanger) {
    NotificationService.showDangerAlert(
      title: '⚠️ 고개 들어 주변을 살피세요!',
      body: '횡단보도에서는 스마트폰이 아주 위험해요!',
    );
  }

  return isDanger;
}
