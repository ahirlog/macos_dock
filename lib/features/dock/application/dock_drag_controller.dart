import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dock_drag_controller.freezed.dart';
part 'dock_drag_controller.g.dart';

/// Ephemeral state of an in-progress drag (never persisted).
@freezed
abstract class DockDragState with _$DockDragState {
  const factory DockDragState({
    /// Id of the app being dragged, `null` when idle.
    String? draggingId,

    /// Insertion index (in the list *without* the dragged app) while the
    /// pointer is over the dock, otherwise `null`.
    int? targetIndex,

    /// Pointer is far enough from the dock that releasing removes the app.
    @Default(false) bool willRemove,
  }) = _DockDragState;

  const DockDragState._();

  bool get isDragging => draggingId != null;
}

@riverpod
class DockDragController extends _$DockDragController {
  @override
  DockDragState build() => const DockDragState();

  void start(String id, int index) =>
      state = DockDragState(draggingId: id, targetIndex: index);

  void hover(int? targetIndex) {
    if (!state.isDragging || state.targetIndex == targetIndex) return;
    state = state.copyWith(targetIndex: targetIndex);
  }

  void setWillRemove({required bool value}) {
    if (!state.isDragging || state.willRemove == value) return;
    state = state.copyWith(willRemove: value);
  }

  void end() => state = const DockDragState();
}
