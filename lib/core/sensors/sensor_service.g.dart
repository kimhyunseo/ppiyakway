// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sensorService)
final sensorServiceProvider = SensorServiceProvider._();

final class SensorServiceProvider
    extends $FunctionalProvider<SensorService, SensorService, SensorService>
    with $Provider<SensorService> {
  SensorServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sensorServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sensorServiceHash();

  @$internal
  @override
  $ProviderElement<SensorService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SensorService create(Ref ref) {
    return sensorService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SensorService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SensorService>(value),
    );
  }
}

String _$sensorServiceHash() => r'ffaed0e8fa7b7728ba58ec48c830eafdef9410e8';

@ProviderFor(tiltAngleStream)
final tiltAngleStreamProvider = TiltAngleStreamProvider._();

final class TiltAngleStreamProvider
    extends $FunctionalProvider<AsyncValue<double>, double, Stream<double>>
    with $FutureModifier<double>, $StreamProvider<double> {
  TiltAngleStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tiltAngleStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tiltAngleStreamHash();

  @$internal
  @override
  $StreamProviderElement<double> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<double> create(Ref ref) {
    return tiltAngleStream(ref);
  }
}

String _$tiltAngleStreamHash() => r'61441287eec45eaef9c2863cd8d72056144c32ad';
