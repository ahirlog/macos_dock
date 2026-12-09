// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the ordered list of pinned apps. Every mutation is persisted.

@ProviderFor(DockController)
final dockControllerProvider = DockControllerProvider._();

/// Owns the ordered list of pinned apps. Every mutation is persisted.
final class DockControllerProvider
    extends $NotifierProvider<DockController, List<DockApp>> {
  /// Owns the ordered list of pinned apps. Every mutation is persisted.
  DockControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dockControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dockControllerHash();

  @$internal
  @override
  DockController create() => DockController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<DockApp> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<DockApp>>(value),
    );
  }
}

String _$dockControllerHash() => r'2e117e205d7ea7afb43e2032ddd594a7cf6c28f3';

/// Owns the ordered list of pinned apps. Every mutation is persisted.

abstract class _$DockController extends $Notifier<List<DockApp>> {
  List<DockApp> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<DockApp>, List<DockApp>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<DockApp>, List<DockApp>>,
              List<DockApp>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Label of the most recently launched app, shown in the menu bar.

@ProviderFor(ActiveApp)
final activeAppProvider = ActiveAppProvider._();

/// Label of the most recently launched app, shown in the menu bar.
final class ActiveAppProvider extends $NotifierProvider<ActiveApp, String?> {
  /// Label of the most recently launched app, shown in the menu bar.
  ActiveAppProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeAppProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeAppHash();

  @$internal
  @override
  ActiveApp create() => ActiveApp();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeAppHash() => r'afe22f97fa4dec624f69e57e82e82fa1303349e1';

/// Label of the most recently launched app, shown in the menu bar.

abstract class _$ActiveApp extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
