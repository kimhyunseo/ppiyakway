// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'direction_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 실시간 이동 방향(Heading)을 API에 최적화된 8방향 문자열(nt, se 등)로 반환하는 Provider

@ProviderFor(currentDirectionPrefix)
final currentDirectionPrefixProvider = CurrentDirectionPrefixProvider._();

/// 실시간 이동 방향(Heading)을 API에 최적화된 8방향 문자열(nt, se 등)로 반환하는 Provider

final class CurrentDirectionPrefixProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// 실시간 이동 방향(Heading)을 API에 최적화된 8방향 문자열(nt, se 등)로 반환하는 Provider
  CurrentDirectionPrefixProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentDirectionPrefixProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentDirectionPrefixHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return currentDirectionPrefix(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$currentDirectionPrefixHash() =>
    r'577ebe36a1df6effae78dc661b4751c261eafdfb';
