import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/signal_state.dart';
import '../repositories/signal_repository.dart';

class GetSignalInfoUseCase {
  final SignalRepository _repository;

  GetSignalInfoUseCase(this._repository);

  /// 특정 교차로 ID에 대한 실시간 신호 상태를 조회합니다.
  Future<Either<Failure, List<SignalState>>> call(String crossroadId) async {
    return await _repository.getSignalInfo(crossroadId);
  }
}
