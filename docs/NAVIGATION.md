# Navigation in Flutter (and this project)

This project uses `go_router` (see `pubspec.yaml`). `go_router` is a high-level router built on top of Flutter's Navigator 2.0.

React Native mapping:
- `react-navigation` (stack/tab/drawer) -> Flutter: `go_router` or `Navigator` + packages
- `navigation.navigate('Screen')` -> `context.go('/route')` (go_router) or `Navigator.pushNamed(context, '/route')`

Minimal examples:

1) Named routes (basic Navigator 1.0):

```dart
// in main.dart
MaterialApp(
  routes: {
    '/': (context) => HomePage(),
    '/details': (context) => DetailsPage(),
  },
);

// navigate
Navigator.pushNamed(context, '/details');
```

2) go_router (recommended in this repo):

```dart
final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (c, s) => HomePage()),
    GoRoute(path: '/details', builder: (c, s) => DetailsPage()),
  ],
);

// in MaterialApp.router
MaterialApp.router(routerConfig: _router);

// navigate
context.go('/details');
```

Deep links, nested navigation, and guards are supported by `go_router`. Look for `GoRouter` and `GoRoute` in `lib/` to find route definitions.

Common tips:
- Use named params in routes: `/product/:id` and read `state.params['id']`.
- Use `context.push()` for a push behavior (back stack) and `context.go()` for replace-like behavior.

If you want, I can summarize the router configuration used in `lib/main.dart` or wherever `GoRouter` is instantiated.
