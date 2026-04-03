import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/signal_remote_datasource.dart';
import '../../data/repositories/signal_repository_impl.dart';
import '../../domain/repositories/signal_repository.dart';
import '../../domain/usecases/get_nearby_crossroads_usecase.dart';
import '../../domain/usecases/get_signal_info_usecase.dart';
import '../../domain/entities/crossroad.dart';

part 'signal_provider.g.dart';

/// DataSource Provider
@riverpod
SignalRemoteDatasource signalRemoteDatasource(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return SignalRemoteDatasource(dio);
}

/// Repository Provider
@riverpod
SignalRepository signalRepository(Ref ref) {
  final remote = ref.watch(signalRemoteDatasourceProvider);
  return SignalRepositoryImpl(remote);
}

/// UseCase Providers
@riverpod
GetNearbyCrossroadsUseCase getNearbyCrossroadsUseCase(Ref ref) {
  final repository = ref.watch(signalRepositoryProvider);
  return GetNearbyCrossroadsUseCase(repository);
}

@riverpod
GetSignalInfoUseCase getSignalInfoUseCase(Ref ref) {
  final repository = ref.watch(signalRepositoryProvider);
  return GetSignalInfoUseCase(repository);
}

/// 특정 지자체의 모든 교차로 정보를 비동기로 로드하는 Provider
@riverpod
Future<List<Crossroad>> nearbyCrossroads(Ref ref, String stdgCd) async {
  final useCase = ref.watch(getNearbyCrossroadsUseCaseProvider);
  final result = await useCase.call(stdgCd);
  
  return result.fold(
    (failure) => throw Exception(failure.message),
    (crossroads) => crossroads,
  );
}
