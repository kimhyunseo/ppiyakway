
/// 위험도(Risk R) 산출 엔진 유스케이스
class CalculateRiskUseCase {
  // 가중치 상수
  static const double w1 = 0.5; // 기울기 가중치 (내려다보면 위험)
  static const double w2 = 0.3; // 속도 가중치 (움직이면 위험)
  static const double w3 = 0.2; // 시간 가중치 (신호가 얼마 안 남으면 위험)

  /// 위험 지수 R 산출 (0.0 ~ 1.0)
  double call({
    required double tiltAngle,      // 0~90도 (90에 가까울수록 바닥 주시)
    required double walkingSpeed,   // m/s (GPS 속도)
    required int remainingSeconds,  // 보행신호 잔여시간 (초)
    required bool isGreen,          // 녹색불 여부
  }) {
    // 1. Distraction(θ) 정규화: 0~90도를 0~1로 변환
    // 45도 이상 숙이면 주의 분산으로 간주 (시그모이드 형태로 정규화 가능하나 단순 선형으로 우선 구현)
    final distraction = (tiltAngle / 90.0).clamp(0.0, 1.0);

    // 2. Speed(v) 정규화: 걷는 속도(0.5~2.0 m/s)를 1.0 위험으로 간주
    // 뛰거나 가만히 있으면 상대적으로 낮음 (횡단보도 위에서 걷는 중일 때 가장 위험)
    double speedRisk = 0.0;
    if (walkingSpeed > 0.5 && walkingSpeed < 3.0) {
      speedRisk = 1.0;
    }

    // 3. Time(t_rem) 위험도: 시간이 적게 남을수록 위험도 상승 (반비례)
    // 60초 기준 정규화
    double timeRiskFactor = 0.0;
    if (remainingSeconds > 0) {
      // 10초 이하면 급격히 위험도 상승
      if (remainingSeconds <= 10) {
        timeRiskFactor = 1.0 - (remainingSeconds / 10.0);
      } else {
        timeRiskFactor = (60.0 - remainingSeconds).clamp(0.0, 60.0) / 60.0;
      }
    } else if (!isGreen) {
      // 빨간불일 때는 기본적으로 시간 위험도가 높음
      timeRiskFactor = 1.0;
    }

    // 최종 위험도 R 계산
    // R = w1 * distraction + w2 * speedRisk + w3 * timeRiskFactor
    // 원래 공식에서 시간 위험은 마이너스 요소(-w3 * t_rem)이지만,
    // 직관적으로 '위험 지수'이므로 시간 부족 시 플러스 요소로 계산
    double r = (w1 * distraction) + (w2 * speedRisk) + (w3 * timeRiskFactor);

    return r.clamp(0.0, 1.0);
  }
}
