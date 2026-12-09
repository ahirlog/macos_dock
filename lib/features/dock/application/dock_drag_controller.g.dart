// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_drag_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DockDragController)
final dockDragControllerProvider = DockDragControllerProvider._();

final class DockDragControllerProvider
    extends $NotifierProvider<DockDragController, DockDragState> {
  DockDragControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dockDragControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dockDragControllerHash();

  @$internal
  @override
  DockDragController create() => DockDragController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DockDragState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DockDragState>(value),
    );
  }
}

String _$dockDragControllerHash() =>
    r'adb03573841b7ea79a602098ea93f8901767a2b1';

abstract class _$DockDragController extends $Notifier<DockDragState> {
  DockDragState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DockDragState, DockDragState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DockDragState, DockDragState>,
              DockDragState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
