import 'package:freezed_annotation/freezed_annotation.dart';

part 'crossroad.freezed.dart';

/// 횡단보도의 물리적 메타데이터를 담는 도메인 엔티티
@freezed
abstract class Crossroad with _$Crossroad {
  const factory Crossroad({
    required String id,      // 교차로 식별자 (crsrdId)
    required String name,    // 교차로명 (crsrdNm)
    required double lat,     // 위도
    required double lng,     // 경도
  }) = _Crossroad;
}
