# Local Storage Options

Common packages:
- `shared_preferences` — simple key/value (strings, ints). Good for small settings.
- `hive` — lightweight NoSQL local DB, fast and no native dependencies.
- `flutter_secure_storage` — encrypted storage for tokens.

`shared_preferences` example:

```dart
import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveToken(String token) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('auth_token', token);
}

Future<String?> readToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('auth_token');
}
```

Where to put this code:
- Create a `LocalStorageService` in `lib/core/services/` that abstracts the underlying package.

Notes:
- For larger local datasets, use `hive` or `sqflite`.
- Always wrap storage calls in try/catch and avoid blocking the UI thread.
