# Project Folder Structure

Overview of the top-level folders in this repository and what they typically contain.

- **android/**: Native Android app and Gradle files. Analogous to `android/` in RN projects.
- **ios/**: Native iOS project files, Xcode workspace and entitlements.
- **lib/**: Main Flutter app code (Dart). You will work here most.
  - `main.dart` — app entry point.
  - `core/` — configs, helpers, models, services, widgets used across the app.
  - `modules/` — feature modules (screens, view models, local widgets per feature).
- **assets/**: Static files (images, JSONs); declared in `pubspec.yaml`.
- **fonts/**: Custom fonts included in the app.
- **translations/**: Localization JSON files (e.g., `en-US.json`, `ar-SA.json`).
- **build/**: Generated build artifacts (ignore for editing).
- **test/**: Unit and widget tests.
- **web/, linux/, macos/, windows/**: Platform-specific runners when building for those platforms.

Files of interest:
- `pubspec.yaml` — dependency manifest and asset declarations.
- `analysis_options.yaml` — Dart analyzer rules (like ESLint/TS configs in RN).

Open [lib/main.dart](lib/main.dart#L1) to start exploring the app runtime.
