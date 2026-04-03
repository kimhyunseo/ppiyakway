// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signal_timer_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 횡단보도 진입 시 실시간으로 신호 정보를 폴링하는 Notifier

@ProviderFor(SignalTimerNotifier)
final signalTimerProvider = SignalTimerNotifierProvider._();

/// 횡단보도 진입 시 실시간으로 신호 정보를 폴링하는 Notifier
final class SignalTimerNotifierProvider
    extends $NotifierProvider<SignalTimerNotifier, AsyncValue<SignalState?>> {
  /// 횡단보도 진입 시 실시간으로 신호 정보를 폴링하는 Notifier
  SignalTimerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signalTimerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signalTimerNotifierHash();

  @$internal
  @override
  SignalTimerNotifier create() => SignalTimerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<SignalState?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<SignalState?>>(value),
    );
  }
}

String _$signalTimerNotifierHash() =>
    r'602862c6bac16780cbe8491e2a5a295b38d3c3ea';

/// 횡단보도 진입 시 실시간으로 신호 정보를 폴링하는 Notifier

abstract class _$SignalTimerNotifier
    extends $Notifier<AsyncValue<SignalState?>> {
  AsyncValue<SignalState?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<SignalState?>, AsyncValue<SignalState?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SignalState?>, AsyncValue<SignalState?>>,
              AsyncValue<SignalState?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
