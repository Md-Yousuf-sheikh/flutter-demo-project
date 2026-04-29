# Flutter Guide for a React Native Developer

This document helps a React Native developer understand and work with this Flutter project. It maps common RN concepts to Flutter equivalents and provides quick run/build commands.

- **Run app (dev):** `flutter run` (choose device/emulator)
- **Run on Android emulator:** `flutter emulators --launch <name>` then `flutter run`.
- **Build APK:** `flutter build apk`
- **Hot reload:** Press `r` in terminal running `flutter run` or use IDE hot reload.

Key concept mappings (React Native -> Flutter):
- Components -> Widgets (`StatelessWidget`, `StatefulWidget`)
- Props -> Constructor parameters on Widgets
- State (useState / Redux) -> `setState`, `Provider`/`Riverpod`/`Bloc`
- Navigation (`react-navigation`) -> `Navigator`, `go_router`, `auto_route`
- Styles -> Widget properties + `ThemeData`
- Stylesheets -> Use `Theme`, small utility classes, or packages like `styled_widget`

Project-specific notes:
- This repo uses `go_router` (see `pubspec.yaml`) for routing.
- `dio` is used for HTTP requests.
- Translations exist in `translations/` (e.g., `en-US.json`, `ar-SA.json`).

If you're used to JSX, think of Flutter's UI as a tree of widgets described in Dart code. Types and null-safety are enforced at compile time.

Next steps: open `lib/main.dart` to see app entry, then explore `lib/modules/` for feature code.
