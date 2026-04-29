# Code Explainers — Key Files

This file explains important files and folders you should inspect first.

- `lib/main.dart`:
  - Entry point. Usually contains `runApp(MyApp())` and global providers, theme, and router setup.

- `lib/core/configs/`:
  - App-level constants and environment configuration.

- `lib/core/helpers/`:
  - Small helper utilities and extensions (formatters, validators).

- `lib/core/models/`:
  - Plain Dart classes representing data models (similar to TS interfaces or Flow types).
  - Example: `product.dart` contains `Product` model — check constructors and `fromJson`/`toJson`.

- `lib/core/services/`:
  - Network clients (Dio), local storage adapters, authentication helpers.

- `lib/core/widgets/`:
  - Reusable UI components.

- `lib/modules/`:
  - Feature modules. Each module typically contains its own `views`, `controllers` or `viewmodels`, and `widgets`.

Tips when reading code:
- Follow `main.dart` to find global providers and router configuration.
- Search for `go_router` usage to understand navigation flows.
- `services/` typically contains the code that calls external APIs (Dio instance, interceptors).

If you want, I can open and summarize specific files like `lib/main.dart` or `lib/core/services/api_service.dart`.
