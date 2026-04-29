# Layouts and Widgets

Flutter UI is built from Widgets. Key concepts:

- `StatelessWidget` — immutable widget (no internal state).
- `StatefulWidget` — has a `State` object and `setState()`.
- Layout widgets: `Row`, `Column`, `Stack`, `Container`, `Padding`, `Center`.
- Scrolling: `ListView`, `SingleChildScrollView`.
- Constraints: parent widgets constrain child size. Use `Expanded` / `Flexible` to control flex behavior.

Responsive tips:
- Use `MediaQuery.of(context).size` or `LayoutBuilder` for responsive breakpoints.
- Wrap top-level content in `SafeArea` to avoid notches and status bar.

Example Column with flex:

```dart
Column(
  children: [
    Expanded(child: WidgetA()),
    SizedBox(height: 16),
    WidgetB(),
  ],
)
```

Think of Flutter layout as a two-pass system: constraints flow down, sizes flow up.
