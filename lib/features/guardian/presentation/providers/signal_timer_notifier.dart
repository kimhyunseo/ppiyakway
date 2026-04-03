import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/signal_state.dart';
import 'geofence_provider.dart';
import 'signal_provider.dart';
import 'direction_provider.dart';

part 'signal_timer_notifier.g.dart';

/// 횡단보도 진입 시 실시간으로 신호 정보를 폴링하는 Notifier
@riverpod
class SignalTimerNotifier extends _$SignalTimerNotifier {
  Timer? _timer;

  @override
  AsyncValue<SignalState?> build() {
    // 지오펜싱 상태(교차로 감지 여부)를 구독
    final geofenceState = ref.watch(geofenceDetectorProvider);
    
    // 교차로 정보가 있으면 타이머 시작, 없으면 정지
    geofenceState.fold(
      () {
        _stopTimer();
      },
      (crossroad) {
        _startTimer(crossroad.id);
      },
    );

    // 컴포넌트가 파괴될 때 타이머 해제
    ref.onDispose(() => _stopTimer());

    return const AsyncValue.data(null);
  }

  void _startTimer(String crossroadId) {
    if (_timer != null) return;

    // 즉시 한 번 호출
    _fetchSignal(crossroadId);

    // 1초마다 반복 호출
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _fetchSignal(crossroadId);
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _fetchSignal(String crossroadId) async {
    final useCase = ref.read(getSignalInfoUseCaseProvider);
    final directionPrefix = ref.read(currentDirectionPrefixProvider);

    final result = await useCase.call(crossroadId);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure.message, StackTrace.current);
      },
      (signalList) {
        // 현재 내가 가고 있는 방향(nt, se 등)의 보행 신호만 필터링
        final mySignal = signalList.firstWhere(
          (s) => s.direction == directionPrefix,
          orElse: () => signalList.first, // 없을 경우 첫 번째 신호를 기본값으로 사용
        );
        
        state = AsyncValue.data(mySignal);
      },
    );
  }
}
