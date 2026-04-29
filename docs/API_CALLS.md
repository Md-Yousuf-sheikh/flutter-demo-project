# API Calls — Using Dio (present in this project)

This project includes `dio` for HTTP requests. `dio` is similar to Axios for JS.

Example basic setup:

```dart
import 'package:dio/dio.dart';

final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

Future<List<Product>> fetchProducts() async {
  final resp = await dio.get('/products');
  final data = resp.data as List;
  return data.map((e) => Product.fromJson(e)).toList();
}
```

Error handling:

```dart
try {
  final resp = await dio.get('/products');
} on DioError catch (e) {
  // network/server error handling
}
```

Parsing JSON:
- Use `dart:convert` or let Dio return decoded JSON when `responseType` is default.
- Convert JSON maps to model instances via `fromJson` constructors.

Best practices:
- Centralize Dio instance (interceptors for auth, logging) in `core/services/`.
- Use repository classes that return domain models to decouple UI from network.
- For large JSON parsing consider using code generation (`json_serializable`).
