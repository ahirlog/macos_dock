// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prefs_dock_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dockRepository)
final dockRepositoryProvider = DockRepositoryProvider._();

final class DockRepositoryProvider
    extends $FunctionalProvider<DockRepository, DockRepository, DockRepository>
    with $Provider<DockRepository> {
  DockRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dockRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dockRepositoryHash();

  @$internal
  @override
  $ProviderElement<DockRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DockRepository create(Ref ref) {
    return dockRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DockRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DockRepository>(value),
    );
  }
}

String _$dockRepositoryHash() => r'1d5be959cb976aaa712b2136f20ab139dad89268';
