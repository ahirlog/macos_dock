import 'dart:async';

import 'package:macos_dock/features/dock/data/prefs_dock_repository.dart';
import 'package:macos_dock/features/dock/domain/default_dock_apps.dart';
import 'package:macos_dock/features/dock/domain/dock_app.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dock_controller.g.dart';

/// An app that was removed, with the slot it occupied (for undo).
typedef RemovedDockApp = ({DockApp app, int index});

/// Owns the ordered list of pinned apps. Every mutation is persisted.
@Riverpod(keepAlive: true)
class DockController extends _$DockController {
  @override
  List<DockApp> build() =>
      ref.watch(dockRepositoryProvider).loadApps() ?? defaultDockApps;

  /// Moves [id] so that it ends up at [toIndex] of the resulting list.
  void reorder(String id, int toIndex) {
    final from = state.indexWhere((a) => a.id == id);
    if (from == -1) return;
    final target = toIndex.clamp(0, state.length - 1);
    if (target == from) return;
    final next = [...state];
    final app = next.removeAt(from);
    next.insert(target, app);
    _commit(next);
  }

  /// Removes [id]; returns what is needed to [restore] it, or `null`.
  RemovedDockApp? remove(String id) {
    final index = state.indexWhere((a) => a.id == id);
    if (index == -1) return null;
    final app = state[index];
    _commit([...state]..removeAt(index));
    return (app: app, index: index);
  }

  /// Puts a previously [remove]d app back where it was.
  void restore(RemovedDockApp removed) {
    if (state.any((a) => a.id == removed.app.id)) return;
    final index = removed.index.clamp(0, state.length);
    _commit([...state]..insert(index, removed.app));
  }

  /// Marks [id] as running. Returns `true` if it was not running before
  /// (i.e. the app has just been launched).
  bool launch(String id) {
    final app = _find(id);
    if (app == null || app.isRunning) return false;
    _replace(app.copyWith(isRunning: true));
    return true;
  }

  /// Marks [id] as no longer running.
  void quit(String id) {
    final app = _find(id);
    if (app == null || !app.isRunning) return;
    _replace(app.copyWith(isRunning: false));
  }

  void reset() => _commit(defaultDockApps);

  DockApp? _find(String id) {
    for (final app in state) {
      if (app.id == id) return app;
    }
    return null;
  }

  void _replace(DockApp updated) => _commit([
    for (final app in state)
      if (app.id == updated.id) updated else app,
  ]);

  void _commit(List<DockApp> next) {
    state = List.unmodifiable(next);
    unawaited(ref.read(dockRepositoryProvider).saveApps(state));
  }
}

/// Label of the most recently launched app, shown in the menu bar.
@Riverpod(keepAlive: true)
class ActiveApp extends _$ActiveApp {
  @override
  String? build() => null;

  // A setter would read oddly at call sites (`notifier.activate = ...`).
  // ignore: use_setters_to_change_properties
  void activate(String? label) => state = label;
}
