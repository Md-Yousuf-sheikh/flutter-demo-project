import 'dart:ui';

extension ColorExtension on Color {
  ColorFilter get filter => ColorFilter.mode(this, BlendMode.srcIn);
}
