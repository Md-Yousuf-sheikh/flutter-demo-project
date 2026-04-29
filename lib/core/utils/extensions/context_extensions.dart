import 'package:flutter/material.dart';

extension LocaleExtension on BuildContext {
  bool get isLTR => Directionality.of(this) == TextDirection.ltr;
  bool get isRTL => Directionality.of(this) == TextDirection.rtl;
}
