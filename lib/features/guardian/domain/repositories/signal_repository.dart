import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/crossroad.dart';
import '../entities/signal_state.dart';

/// Domain Layer에서 Data Layer에 접근하기 위한 추상화된 행동 명세
abstract class SignalRepository {
  /// 지자체 코드(stdgCd)를 기반으로 해당 지역의 교차로 메타정보 목록을 불러옵니다.
  Future<Either<Failure, List<Crossroad>>> getNearbyCrossroads(String stdgCd);

  /// 교차로 ID(crsrdId)를 기반으로 현재 해당 교차로의 8방향 신호 상세 상태를 불러옵니다.
  /// 호출 시 모든 방향 정보가 포함된 모델을 가공하여 필요한 방향 정보들만 반환할 수 있도록 List로 설계합니다.
  Future<Either<Failure, List<SignalState>>> getSignalInfo(String crossroadId);
}
