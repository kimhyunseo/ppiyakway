// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geofence_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 현재 위치 근처에 횡단보도가 있는지(Geofencing) 여부를 실시간으로 관리하는 Provider

@ProviderFor(GeofenceDetector)
final geofenceDetectorProvider = GeofenceDetectorProvider._();

/// 현재 위치 근처에 횡단보도가 있는지(Geofencing) 여부를 실시간으로 관리하는 Provider
final class GeofenceDetectorProvider
    extends $NotifierProvider<GeofenceDetector, Option<Crossroad>> {
  /// 현재 위치 근처에 횡단보도가 있는지(Geofencing) 여부를 실시간으로 관리하는 Provider
  GeofenceDetectorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geofenceDetectorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geofenceDetectorHash();

  @$internal
  @override
  GeofenceDetector create() => GeofenceDetector();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Option<Crossroad> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Option<Crossroad>>(value),
    );
  }
}

String _$geofenceDetectorHash() => r'3e393556451c0105704f66cf82ef1a2e03c05267';

/// 현재 위치 근처에 횡단보도가 있는지(Geofencing) 여부를 실시간으로 관리하는 Provider

abstract class _$GeofenceDetector extends $Notifier<Option<Crossroad>> {
  Option<Crossroad> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<Option<Crossroad>, Option<Crossroad>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Option<Crossroad>, Option<Crossroad>>,
              Option<Crossroad>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
