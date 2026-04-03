// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guardian_monitor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GuardianMonitor)
final guardianMonitorProvider = GuardianMonitorProvider._();

final class GuardianMonitorProvider
    extends $StreamNotifierProvider<GuardianMonitor, GuardianStatusModel> {
  GuardianMonitorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'guardianMonitorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$guardianMonitorHash();

  @$internal
  @override
  GuardianMonitor create() => GuardianMonitor();
}

String _$guardianMonitorHash() => r'1103004cefe73d0552d18567ac1bd009b58cbb50';

abstract class _$GuardianMonitor extends $StreamNotifier<GuardianStatusModel> {
  Stream<GuardianStatusModel> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<GuardianStatusModel>, GuardianStatusModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GuardianStatusModel>, GuardianStatusModel>,
              AsyncValue<GuardianStatusModel>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 주간 안전 점수 데이터 (차트용)

@ProviderFor(safetyScoreHistory)
final safetyScoreHistoryProvider = SafetyScoreHistoryProvider._();

/// 주간 안전 점수 데이터 (차트용)

final class SafetyScoreHistoryProvider
    extends
        $FunctionalProvider<
          List<SafetyScoreHistory>,
          List<SafetyScoreHistory>,
          List<SafetyScoreHistory>
        >
    with $Provider<List<SafetyScoreHistory>> {
  /// 주간 안전 점수 데이터 (차트용)
  SafetyScoreHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'safetyScoreHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$safetyScoreHistoryHash();

  @$internal
  @override
  $ProviderElement<List<SafetyScoreHistory>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<SafetyScoreHistory> create(Ref ref) {
    return safetyScoreHistory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SafetyScoreHistory> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SafetyScoreHistory>>(value),
    );
  }
}

String _$safetyScoreHistoryHash() =>
    r'5ea90af9e4a0be176b5c1d3470e703b7b3839132';
