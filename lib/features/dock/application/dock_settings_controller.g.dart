// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_settings_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DockSettingsController)
final dockSettingsControllerProvider = DockSettingsControllerProvider._();

final class DockSettingsControllerProvider
    extends $NotifierProvider<DockSettingsController, DockSettings> {
  DockSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dockSettingsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dockSettingsControllerHash();

  @$internal
  @override
  DockSettingsController create() => DockSettingsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DockSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DockSettings>(value),
    );
  }
}

String _$dockSettingsControllerHash() =>
    r'491f7679cbc6413b28114863b62e793d39afdd58';

abstract class _$DockSettingsController extends $Notifier<DockSettings> {
  DockSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DockSettings, DockSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DockSettings, DockSettings>,
              DockSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
