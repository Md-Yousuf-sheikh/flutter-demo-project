import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension NavigatorExtensions on BuildContext {
  String? get currentRoute {
    try {
      return GoRouterState.of(this).uri.toString();
    } catch (e) {
      return null;
    }
  }
}
