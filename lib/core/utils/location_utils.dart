import 'dart:math';

class LocationUtils {
  LocationUtils._();

  /// Haversine 공식을 활용한 두 좌표 간의 거리 계산 (단위: 미터)
  static double calculateDistanceInMeters(
      double startLat, double startLng, double endLat, double endLng) {
    const double earthRadius = 6371000; // 지구 반지름 (m)
    final double dLat = _degreesToRadians(endLat - startLat);
    final double dLng = _degreesToRadians(endLng - startLng);

    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(startLat)) *
            cos(_degreesToRadians(endLat)) *
            sin(dLng / 2) *
            sin(dLng / 2);

    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  static double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }
}
