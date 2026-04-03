import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/sensors/location_service.dart';

part 'location_provider.g.dart';

/// 싱글톤 위치 서비스 Provider
@riverpod
LocationService locationService(Ref ref) {
  return LocationService();
}

/// 실시간 위치 정보를 지속적으로 스트림하여 방출하는 Provider
@riverpod
Stream<Position> positionStream(Ref ref) {
  final service = ref.watch(locationServiceProvider);
  return service.positionStream;
}
