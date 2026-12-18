# macos_dock

A macOS-style dock built with Flutter: frosted glass, fish-eye magnification, drag to reorder, drag out to remove (with undo), launch bounce, auto-hide and persisted settings. It sits on a small desktop with an animated wallpaper and a menu bar.

[![Demo: magnification, launch, reorder, remove and undo, dark mode, and docking on the left](docs/demo/demo.webp)](docs/demo/demo.mp4)

*Click the demo for the full-quality video.*

| Dark appearance and settings | Dragging an icon to a new place |
| --- | --- |
| ![Dark desktop with the settings panel open](docs/screenshots/settings-dark.png) | ![Safari icon being dragged along the dock](docs/screenshots/drag.png) |

<details>
<summary>Video of the original version, before the rewrite</summary>

https://github.com/user-attachments/assets/fba848a7-e01f-4046-991f-4c9c656ee4be

</details>

## Getting started

You need Flutter with Dart 3.13 or newer (developed on Flutter 3.47.5). The project targets web, Android and iOS.

```bash
git clone https://github.com/ahirlog/macos_dock.git
cd macos_dock
flutter pub get
flutter run -d chrome
```

The generated code is committed, so you don't need to run `build_runner` first.

## Features

| Area | What it does |
| --- | --- |
| Magnification | Squared-cosine falloff around the pointer. Neighbouring icons spread apart and the effect eases in and out on hover. |
| Tooltips | A label pill slides in next to the hovered icon. |
| Launch | Click to launch: the icon hops three times and a running dot appears. The menu bar shows the active app. Right-click quits the app. |
| Reorder | Drag an icon along the dock. A gap opens where it will land and the other icons slide out of the way. |
| Remove | Drag an icon well away from the dock. It shows a "Remove" badge, plays a poof effect on release and offers an **Undo** snackbar. A short drag just snaps back. |
| Settings | Icon size, magnification on/off and amount, position (bottom/left/right), auto-hide, dark appearance, plus buttons to reset the dock and the settings. |
| Persistence | App order and settings are saved with `shared_preferences` and survive restarts. |
| Accessibility | Screen-reader labels (including running state), a focus ring and keyboard control. Animations are turned off when the platform asks for reduced motion. |

## Controls

| Action | Mouse or touch | Keyboard (icon focused) |
| --- | --- | --- |
| Launch an app | Click or tap | `Enter` or `Space` |
| Quit an app | Right-click | |
| Reorder | Drag along the dock | `Alt` + arrow keys |
| Remove | Drag well away from the dock | `Delete` or `Backspace` |
| Show a hidden dock | Move to, or tap, the screen edge | |
| Open settings | Slider button in the menu bar | |

## Customizing

- **Add an app:** add its icon to `DockIconRegistry` in `lib/features/dock/domain/dock_icon_registry.dart`, then add a `DockApp` with a unique `id` to `default_dock_apps.dart`. If you have already changed the dock, its saved contents take priority, so press **Reset Dock** in settings to see the new app.
- **Change the default settings:** edit the defaults and slider limits in `dock_settings.dart`.
- **Tune the animations:** durations and curves are in `lib/core/constants/motion.dart`.
- **Change the glass look:** colors, blur and corner radius are in `lib/app/theme/dock_theme.dart`.

## Architecture

Feature-first layout. Each feature is split into domain, data, application and presentation layers.

```
lib/
  main.dart                  # calls bootstrap()
  bootstrap.dart             # prefs init, error handlers, ProviderScope
  app/                       # MaterialApp + theming (DockTheme ThemeExtension)
  core/
    constants/motion.dart    # every duration / curve in one place
    providers/               # sharedPreferencesProvider (overridden at boot)
    utils/                   # magnification maths, reduced-motion helper
  features/
    dock/
      domain/                # freezed models: DockApp, DockSettings, DockPosition
      data/                  # DockRepository + SharedPreferences implementation
      application/           # Riverpod notifiers: dock, settings, drag, active app
      presentation/          # Dock widget + icon, tooltip, glass, poof, feedback
    desktop/                 # wallpaper, menu bar, clock, DesktopPage
    settings/                # settings panel
```

**How data moves:** widgets call notifier methods (`reorder`, `remove`, `launch`, …). Each notifier makes a new immutable state and saves it through `DockRepository`, and the widgets rebuild from `ref.watch`. Drag state and active app live in their own providers and are never saved. Hover position and magnification intensity are kept as local widget state, because they change every frame.

**Stack:** Riverpod 3 with `riverpod_generator`, `freezed` + `json_serializable`, `shared_preferences`, `very_good_analysis`, `mocktail`.

## Development

```bash
dart run build_runner build -d     # regenerate *.g.dart / *.freezed.dart after model or provider changes
flutter analyze
flutter test
flutter build web
```

## Tests

- `test/core`: magnification maths
- `test/features/dock/data`: repository round-trip, corrupt data, unknown icons
- `test/features/dock/application`: notifiers, using a mocked repository
- `test/features/dock/presentation`: launch, reorder (horizontal and vertical), remove + undo, snap-back, hover magnification, auto-hide
- `test/app_test.dart`: the app boots and the settings panel opens
