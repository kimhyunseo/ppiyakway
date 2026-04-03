import 'dart:math' as math;
import 'package:sensors_plus/sensors_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sensor_service.g.dart';

/// 스마트폰의 기울기(내려다보는 각도)를 계산하는 서비스
class SensorService {
  /// 가속도 데이터를 바탕으로 피치(Pitch) 각도(0~90도)를 계산
  /// 0도: 정면을 보고 있음 (수직)
  /// 90도: 바닥을 보고 있음 (수평)
  double calculateTiltAngle(AccelerometerEvent event) {
    // 가속도 벡터 [x, y, z]
    // z축 가속도를 활용하여 중력 방향과의 각도를 계산
    final double x = event.x;
    final double y = event.y;
    final double z = event.z;

    // 피치 각도 계산 (라디안 -> 도)
    // atan2를 사용하여 y축(세로)과 z축(앞뒤) 사이의 각도를 구함
    double pitch = math.atan2(y, math.sqrt(x * x + z * z)) * (180 / math.pi);
    
    // 사용자가 휴대폰을 자연스럽게 들고 있는 범위를 고려하여 정규화 (0~90도)
    // 보통 90도에 가까울수록 바닥(스마트폰 화면)을 정면으로 보고 있는 상태
    // 0도에 가까울수록 휴대폰을 세워 정면을 주시하는 상태
    double normalizedAngle = (pitch + 90).clamp(0, 90);
    
    return normalizedAngle;
  }

  /// 실시간 가공된 기울기 스트림 제공
  Stream<double> get tiltAngleStream => accelerometerEventStream().map(calculateTiltAngle);
}

@riverpod
SensorService sensorService(Ref ref) => SensorService();

@riverpod
Stream<double> tiltAngleStream(Ref ref) {
  return ref.watch(sensorServiceProvider).tiltAngleStream;
}
