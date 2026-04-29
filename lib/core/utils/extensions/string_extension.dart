import 'package:flutter/services.dart';
import 'package:mime/mime.dart';

extension StringExtension on String {
  Future<void> copy() async =>
      await Clipboard.setData(ClipboardData(text: this));

  String slice(int start, int end) =>
      length > end ? substring(start, end) : this;

  String? get tryParse {
    final val = trim();
    return val.isEmpty ? null : val;
  }

  String get capitalizeFirstLetter =>
      "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
}

extension StringParser on String {
  bool get isHexColor {
    final hexRegex = RegExp(
      r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$',
    );
    return hexRegex.hasMatch(trim());
  }
  Color? get parseColor {
    final value = int.tryParse(replaceAll('#', '0xff'));
    return value == null? null: Color(value);
  }
}

extension URLExtension on String {
  String? get mimeType => lookupMimeType(this);
}