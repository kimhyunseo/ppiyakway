// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(calculateRiskUseCase)
final calculateRiskUseCaseProvider = CalculateRiskUseCaseProvider._();

final class CalculateRiskUseCaseProvider
    extends
        $FunctionalProvider<
          CalculateRiskUseCase,
          CalculateRiskUseCase,
          CalculateRiskUseCase
        >
    with $Provider<CalculateRiskUseCase> {
  CalculateRiskUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calculateRiskUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calculateRiskUseCaseHash();

  @$internal
  @override
  $ProviderElement<CalculateRiskUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalculateRiskUseCase create(Ref ref) {
    return calculateRiskUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalculateRiskUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalculateRiskUseCase>(value),
    );
  }
}

String _$calculateRiskUseCaseHash() =>
    r'738625f1362317c3bdd312505622cf05b4d2c770';

/// 실시간 위험도 R을 산출하여 상태로 노출하는 Provider

@ProviderFor(currentRiskLevel)
final currentRiskLevelProvider = CurrentRiskLevelProvider._();

/// 실시간 위험도 R을 산출하여 상태로 노출하는 Provider

final class CurrentRiskLevelProvider
    extends $FunctionalProvider<double, double, double>
    with $Provider<double> {
  /// 실시간 위험도 R을 산출하여 상태로 노출하는 Provider
  CurrentRiskLevelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentRiskLevelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentRiskLevelHash();

  @$internal
  @override
  $ProviderElement<double> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  double create(Ref ref) {
    return currentRiskLevel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$currentRiskLevelHash() => r'788196f455bb13af34cfb5725cca7d392134e7a0';

/// 위험 상태 여부 (임계값 0.6) 및 알림 트리거

@ProviderFor(isDangerStatus)
final isDangerStatusProvider = IsDangerStatusProvider._();

/// 위험 상태 여부 (임계값 0.6) 및 알림 트리거

final class IsDangerStatusProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// 위험 상태 여부 (임계값 0.6) 및 알림 트리거
  IsDangerStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isDangerStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isDangerStatusHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isDangerStatus(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isDangerStatusHash() => r'e2138e4f646af1b39edeff04c1a89573bafa5789';
