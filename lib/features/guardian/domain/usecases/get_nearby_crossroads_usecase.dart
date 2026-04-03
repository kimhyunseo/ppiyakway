import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/crossroad.dart';
import '../repositories/signal_repository.dart';

class GetNearbyCrossroadsUseCase {
  final SignalRepository _repository;

  GetNearbyCrossroadsUseCase(this._repository);

  /// 특정 지자체 코드(stdgCd)를 기반으로 인근 교차로 목록을 조회합니다.
  Future<Either<Failure, List<Crossroad>>> call(String stdgCd) async {
    return await _repository.getNearbyCrossroads(stdgCd);
  }
}
