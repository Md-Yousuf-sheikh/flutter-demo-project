import 'package:flutter/material.dart';

final navigator = _NavigationService.instance;

class _NavigationService {
  _NavigationService._();
  static final _NavigationService _instance = _NavigationService._();
  static _NavigationService get instance => _instance;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  BuildContext get context => navigatorKey.currentContext!;
}
