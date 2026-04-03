import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/direction_utils.dart';
import 'location_provider.dart';

part 'direction_provider.g.dart';

/// 실시간 이동 방향(Heading)을 API에 최적화된 8방향 문자열(nt, se 등)로 반환하는 Provider
@riverpod
String currentDirectionPrefix(Ref ref) {
  final positionAsync = ref.watch(positionStreamProvider);

  return positionAsync.when(
    data: (pos) => DirectionUtils.getDirectionPrefix(pos.heading),
    error: (_, _) => 'nt', // 기본 에러 시 북쪽(nt) 반환
    loading: () => 'nt',
  );
}
