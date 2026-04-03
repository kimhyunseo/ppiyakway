import 'package:freezed_annotation/freezed_annotation.dart';

part 'signal_state.freezed.dart';

/// 실시간 보행 신호의 상태와 정보를 담고 있는 도메인 엔티티
@freezed
abstract class SignalState with _$SignalState {
  const factory SignalState({
    required String crossroadId,
    required String direction,        // 8방향 기준 (예: nt, ne ...)
    required int pedestrianRemaining, // 보행 잔여시간 (초)
    required String pedestrianStatus, // 상태명 (예: '녹색', '적색')
    required DateTime fetchedAt,      // 데이터 패치 기준 시간
  }) = _SignalState;
}
