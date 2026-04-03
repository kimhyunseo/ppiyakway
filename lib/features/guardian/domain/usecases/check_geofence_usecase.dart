import 'package:fpdart/fpdart.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/location_utils.dart';
import '../entities/crossroad.dart';

/// 현재 GPS 위치를 기반으로 50m 이내에 있는 교차로를 필터링하는 UseCase
class CheckGeofenceUsecase {
  /// [currentLat], [currentLng]: 현재 내 위치 (기기 GPS)
  /// [allCrossroads]: API 등으로 받아온 모든 교차로 목록
  /// [Either]: 에러 발생 시 Failure 반환, 성공 시 가장 가까운 횡단보도를 옵셔널하게 반환
  Option<Crossroad> call({
    required double currentLat,
    required double currentLng,
    required List<Crossroad> allCrossroads,
  }) {
    if (allCrossroads.isEmpty) return const None();

    Crossroad? nearest;
    double minDistance = double.infinity;

    for (final crossroad in allCrossroads) {
      final distance = LocationUtils.calculateDistanceInMeters(
        currentLat,
        currentLng,
        crossroad.lat,
        crossroad.lng,
      );

      // 설정 반경 (현재 50m) 이내이면서 가장 가까운 교차로 추출
      if (distance <= AppConstants.geofenceRadiusMeters && distance < minDistance) {
        minDistance = distance;
        nearest = crossroad;
      }
    }

    return nearest != null ? Some(nearest) : const None();
  }
}
