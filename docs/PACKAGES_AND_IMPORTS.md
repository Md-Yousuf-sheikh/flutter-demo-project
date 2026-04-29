# Packages and Imports (pubspec.yaml)

- Dependencies are declared in `pubspec.yaml` (similar to `package.json`).
- Run `flutter pub get` (or your IDE will run it) to install packages.

Importing packages in Dart:
- Package import: `import 'package:dio/dio.dart';`
- Relative import: `import '../core/models/product.dart';`

Example `pubspec.yaml` snippet:

```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^17.0.0
  dio: ^5.9.0
```

Tips:
- Add assets (images, JSON) under `flutter: assets:` in `pubspec.yaml`.
- Use `dev_dependencies` for test and build tools (like `build_runner`).
- After editing `pubspec.yaml`, run `flutter pub get`.
