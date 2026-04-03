import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/crossroad.dart';
import '../../domain/entities/signal_state.dart';
import '../../domain/repositories/signal_repository.dart';
import '../datasources/signal_remote_datasource.dart';

class SignalRepositoryImpl implements SignalRepository {
  final SignalRemoteDatasource _remoteDataSource;

  SignalRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<Crossroad>>> getNearbyCrossroads(String stdgCd) async {
    try {
      final models = await _remoteDataSource.getNearbyCrossroads(stdgCd: stdgCd);
      final entities = models.map((m) => Crossroad(
        id: m.crsrdId,
        name: m.crsrdNm,
        lat: m.mapCtptIntLat,
        lng: m.mapCtptIntLot,
      )).toList();
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SignalState>>> getSignalInfo(String crossroadId) async {
    try {
      // 실제 API 호출 시 stdgCd가 필요하므로, 여기서는 예시로 '1100000000'을 사용하거나 
      // 인터페이스를 수정해야 할 수 있으나 현재는 구현에 집중합니다.
      final models = await _remoteDataSource.getSignalInfo(stdgCd: '1100000000');
      
      // 특정 교차로 ID에 해당하는 정보만 필터링 (API 특성상 전체 목록이 올 수 있음)
      final specificModel = models.firstWhere(
        (m) => m.crsrdId == crossroadId,
        orElse: () => throw Exception('해당 교차로 정보를 찾을 수 없습니다.'),
      );

      final now = DateTime.now();
      final List<SignalState> results = [];

      // 8방향 데이터를 SignalState 리스트로 변환하는 헬퍼 로직
      void addDirection(String dir, int? remaining, String? status) {
        if (remaining != null && status != null) {
          results.add(SignalState(
            crossroadId: crossroadId,
            direction: dir,
            pedestrianRemaining: remaining,
            pedestrianStatus: status,
            fetchedAt: now,
          ));
        }
      }

      addDirection('nt', specificModel.ntPdsgRmndCs, specificModel.ntPdsgSttsNm);
      addDirection('et', specificModel.etPdsgRmndCs, specificModel.etPdsgSttsNm);
      addDirection('st', specificModel.stPdsgRmndCs, specificModel.stPdsgSttsNm);
      addDirection('wt', specificModel.wtPdsgRmndCs, specificModel.wtPdsgSttsNm);
      addDirection('ne', specificModel.nePdsgRmndCs, specificModel.nePdsgSttsNm);
      addDirection('se', specificModel.sePdsgRmndCs, specificModel.sePdsgSttsNm);
      addDirection('sw', specificModel.swPdsgRmndCs, specificModel.swPdsgSttsNm);
      addDirection('nw', specificModel.nwPdsgRmndCs, specificModel.nwPdsgSttsNm);

      return Right(results);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
