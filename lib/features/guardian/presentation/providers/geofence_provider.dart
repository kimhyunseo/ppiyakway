import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ppiyakway/features/guardian/domain/entities/crossroad.dart';
import 'package:ppiyakway/features/guardian/domain/usecases/check_geofence_usecase.dart';
import 'package:ppiyakway/features/guardian/presentation/providers/location_provider.dart';
import 'package:ppiyakway/features/guardian/presentation/providers/signal_provider.dart';
import 'package:fpdart/fpdart.dart';

part 'geofence_provider.g.dart';

/// 현재 위치 근처에 횡단보도가 있는지(Geofencing) 여부를 실시간으로 관리하는 Provider
@riverpod
class GeofenceDetector extends _$GeofenceDetector {
  @override
  Option<Crossroad> build() {
    // 1. 현재 위치 근근처 지자체 코드 (우선 테스트용으로 서울 1100000000 사용)
    const String stdgCd = '1100000000';
    
    // 2. 해당 지자체의 모든 교차로 정보 구독
    final crossroadsAsync = ref.watch(nearbyCrossroadsProvider(stdgCd));
    
    // 3. 위치 스트림 구독
    final positionAsync = ref.watch(positionStreamProvider);
    
    return crossroadsAsync.when(
      data: (allCrossroads) {
        return positionAsync.when(
          data: (pos) {
            final usecase = CheckGeofenceUsecase();
            return usecase.call(
              currentLat: pos.latitude,
              currentLng: pos.longitude,
              allCrossroads: allCrossroads,
            );
          },
          error: (_, _) => const None(),
          loading: () => const None(),
        );
      },
      error: (_, _) => const None(),
      loading: () => const None(),
    );
  }
}
