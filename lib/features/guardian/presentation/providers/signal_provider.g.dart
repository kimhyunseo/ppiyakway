// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signal_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// DataSource Provider

@ProviderFor(signalRemoteDatasource)
final signalRemoteDatasourceProvider = SignalRemoteDatasourceProvider._();

/// DataSource Provider

final class SignalRemoteDatasourceProvider
    extends
        $FunctionalProvider<
          SignalRemoteDatasource,
          SignalRemoteDatasource,
          SignalRemoteDatasource
        >
    with $Provider<SignalRemoteDatasource> {
  /// DataSource Provider
  SignalRemoteDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signalRemoteDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signalRemoteDatasourceHash();

  @$internal
  @override
  $ProviderElement<SignalRemoteDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SignalRemoteDatasource create(Ref ref) {
    return signalRemoteDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignalRemoteDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignalRemoteDatasource>(value),
    );
  }
}

String _$signalRemoteDatasourceHash() =>
    r'27fc9689932a294afed7457d1cc7489cd2402f53';

/// Repository Provider

@ProviderFor(signalRepository)
final signalRepositoryProvider = SignalRepositoryProvider._();

/// Repository Provider

final class SignalRepositoryProvider
    extends
        $FunctionalProvider<
          SignalRepository,
          SignalRepository,
          SignalRepository
        >
    with $Provider<SignalRepository> {
  /// Repository Provider
  SignalRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signalRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signalRepositoryHash();

  @$internal
  @override
  $ProviderElement<SignalRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignalRepository create(Ref ref) {
    return signalRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignalRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignalRepository>(value),
    );
  }
}

String _$signalRepositoryHash() => r'6366cb5b49462a07bd93fb8917e3535bd4844356';

/// UseCase Providers

@ProviderFor(getNearbyCrossroadsUseCase)
final getNearbyCrossroadsUseCaseProvider =
    GetNearbyCrossroadsUseCaseProvider._();

/// UseCase Providers

final class GetNearbyCrossroadsUseCaseProvider
    extends
        $FunctionalProvider<
          GetNearbyCrossroadsUseCase,
          GetNearbyCrossroadsUseCase,
          GetNearbyCrossroadsUseCase
        >
    with $Provider<GetNearbyCrossroadsUseCase> {
  /// UseCase Providers
  GetNearbyCrossroadsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNearbyCrossroadsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNearbyCrossroadsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetNearbyCrossroadsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetNearbyCrossroadsUseCase create(Ref ref) {
    return getNearbyCrossroadsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNearbyCrossroadsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNearbyCrossroadsUseCase>(value),
    );
  }
}

String _$getNearbyCrossroadsUseCaseHash() =>
    r'4814e2801b4c5d466366e32f500ee6f5033a2ca8';

@ProviderFor(getSignalInfoUseCase)
final getSignalInfoUseCaseProvider = GetSignalInfoUseCaseProvider._();

final class GetSignalInfoUseCaseProvider
    extends
        $FunctionalProvider<
          GetSignalInfoUseCase,
          GetSignalInfoUseCase,
          GetSignalInfoUseCase
        >
    with $Provider<GetSignalInfoUseCase> {
  GetSignalInfoUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getSignalInfoUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getSignalInfoUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetSignalInfoUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetSignalInfoUseCase create(Ref ref) {
    return getSignalInfoUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetSignalInfoUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetSignalInfoUseCase>(value),
    );
  }
}

String _$getSignalInfoUseCaseHash() =>
    r'21f2e227c29832923deca16fa49560e94075e3dd';

/// 특정 지자체의 모든 교차로 정보를 비동기로 로드하는 Provider

@ProviderFor(nearbyCrossroads)
final nearbyCrossroadsProvider = NearbyCrossroadsFamily._();

/// 특정 지자체의 모든 교차로 정보를 비동기로 로드하는 Provider

final class NearbyCrossroadsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Crossroad>>,
          List<Crossroad>,
          FutureOr<List<Crossroad>>
        >
    with $FutureModifier<List<Crossroad>>, $FutureProvider<List<Crossroad>> {
  /// 특정 지자체의 모든 교차로 정보를 비동기로 로드하는 Provider
  NearbyCrossroadsProvider._({
    required NearbyCrossroadsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'nearbyCrossroadsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nearbyCrossroadsHash();

  @override
  String toString() {
    return r'nearbyCrossroadsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Crossroad>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Crossroad>> create(Ref ref) {
    final argument = this.argument as String;
    return nearbyCrossroads(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is NearbyCrossroadsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$nearbyCrossroadsHash() => r'86c1f0f691adf3baf6e159c93c01695116ebfde0';

/// 특정 지자체의 모든 교차로 정보를 비동기로 로드하는 Provider

final class NearbyCrossroadsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Crossroad>>, String> {
  NearbyCrossroadsFamily._()
    : super(
        retry: null,
        name: r'nearbyCrossroadsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 특정 지자체의 모든 교차로 정보를 비동기로 로드하는 Provider

  NearbyCrossroadsProvider call(String stdgCd) =>
      NearbyCrossroadsProvider._(argument: stdgCd, from: this);

  @override
  String toString() => r'nearbyCrossroadsProvider';
}
