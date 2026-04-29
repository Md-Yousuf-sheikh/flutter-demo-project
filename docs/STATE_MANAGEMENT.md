# State Management Options

Flutter supports multiple state-management approaches. Short mapping to RN patterns:
- `setState` -> local component state (like React `useState`)
- `InheritedWidget`/`Provider` -> React Context
- `Riverpod` -> improved Provider with better testability
- `Bloc` -> Redux-like (events -> state)

This project likely uses simple providers or localized state. For quick start, `Provider` + `ChangeNotifier` is easy.

ChangeNotifier example:

```dart
class CartModel extends ChangeNotifier {
  final List<Item> _items = [];
  List<Item> get items => List.unmodifiable(_items);
  void add(Item i) { _items.add(i); notifyListeners(); }
}

// provide
ChangeNotifierProvider(create: (_) => CartModel()),

// consume (in a widget)
final cart = context.read<CartModel>();
```

Riverpod example (functional, safer):

```dart
final cartProvider = ChangeNotifierProvider((_) => CartModel());

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    return Text('Items: ${cart.items.length}');
  }
}
```

Which to choose:
- Small apps: `setState` + `Provider`.
- Medium/large: `Riverpod` or `Bloc` for clearer separation.

I can inspect the project and summarize the exact pattern used if you want.
