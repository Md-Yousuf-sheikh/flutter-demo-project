import 'package:flutter/material.dart';

abstract class Validator {
  bool isEmpty(var value);
  bool isNotEmpty(var value);
  bool isMatch(
    var value1,
    var value2, {
    bool ignoreCase = true,
    bool allowNullOrEmpty = false,
    bool orElse = false,
  });
  bool isNotMatch(
    var value1,
    var value2, {
    bool ignoreCase = true,
    bool allowNullOrEmpty = false,
    bool orElse = false,
  });
  bool isContain(var value1, var value2, {bool ignoreCase = true});
  bool isNotContain(var value1, var value2, {bool ignoreCase = true});
  String? validateField(var value, {required String errorMessage});
  String? validateEmail(var value, {required String errorMessage});
  String? validatePhone(var value, {required String errorMessage});
  String? validatePassword(var value, {required String errorMessage});
  String? string(var value);
  bool isValidUrl(var value);
}

final validator = _CustomValidator.instance;

class _CustomValidator implements Validator {
  _CustomValidator._();
  static final _CustomValidator _instance = _CustomValidator._();
  static _CustomValidator get instance => _instance;

  @override
  String? string(var value, {var orElse = '', bool lowercase = false}) {
    return isEmpty(value)
        ? orElse
        : value is TextEditingController
        ? lowercase
              ? value.text.toString().trim().toLowerCase()
              : value.text.toString().trim()
        : lowercase
        ? value.toString().trim().toLowerCase()
        : value.toString().trim();
  }

  @override
  bool isEmpty(var value) {
    return value == null
        ? true
        : value is String
        ? (value.trim().isEmpty)
        : value is bool
        ? (value)
        : value is TextEditingController
        ? (value.text.isEmpty)
        : value is List
        ? (value.isEmpty)
        : (value == null);
  }

  @override
  bool isNotEmpty(var value) {
    return !isEmpty(value);
  }

  @override
  bool isContain(var value1, var value2, {bool ignoreCase = true}) {
    return isEmpty(value1) || isEmpty(value2)
        ? false
        : value1 is List
        ? value1
              .map((item) => string(item, lowercase: ignoreCase))
              .toList()
              .contains(string(value2, lowercase: ignoreCase))
        : string(
            value1,
            lowercase: ignoreCase,
          )!.contains(string(value2, lowercase: ignoreCase)!);
  }

  @override
  bool isNotContain(var value1, var value2, {bool ignoreCase = true}) {
    return !isContain(value1, value2, ignoreCase: ignoreCase);
  }

  @override
  bool isMatch(
    var value1,
    var value2, {
    bool ignoreCase = true,
    bool allowNullOrEmpty = false,
    bool orElse = false,
  }) {
    return (allowNullOrEmpty
            ? (isEmpty(value1) && isEmpty(value2))
            : (isEmpty(value1) || isEmpty(value2)))
        ? orElse
        : string(value1, lowercase: ignoreCase) ==
              string(value2, lowercase: ignoreCase);
  }

  @override
  bool isNotMatch(
    var value1,
    var value2, {
    bool ignoreCase = true,
    bool allowNullOrEmpty = false,
    bool orElse = false,
  }) {
    return !isMatch(value1, value2, ignoreCase: ignoreCase);
  }

  @override
  String? validateField(var value, {required String errorMessage}) {
    if (isEmpty(value)) return errorMessage;
    return null;
  }

  @override
  String? validateEmail(var value, {required String errorMessage}) {
    if (isEmpty(value)) return errorMessage;
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(string(value)!)) {
      return errorMessage;
    }
    return null;
  }

  @override
  String? validatePhone(var value, {required String errorMessage}) {
    if (isEmpty(value)) {
      return errorMessage;
    } else if (string(value)!.length < 9 || string(value)!.length >= 18) {
      return errorMessage;
    }
    return null;
  }

  @override
  String? validatePassword(var value, {required String errorMessage}) {
    if (isEmpty(value)) {
      return errorMessage;
    } else if (string(value)!.length < 8) {
      return errorMessage;
    }
    return null;
  }

  @override
  bool isValidUrl(var value) {
    return Uri.tryParse(value ?? '')?.hasAbsolutePath ?? false;
  }
}
