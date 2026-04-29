import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import '../helpers/local_storage.dart';
import '../helpers/theme_loader.dart';
import '../services/app_settings.dart';
import '../utils/constants.dart';
import '../utils/enums/environment_enum.dart';

final appConfig = _AppConfig.instance;

class _AppConfig {
  _AppConfig._internal();
  static final _AppConfig _instance = _AppConfig._internal();
  static _AppConfig get instance => _instance;

  Future<void> init() async {
    // Allow bad certificates in non-production environments
    if (environment != Environment.production) {
      HttpOverrides.global = _MyHttpOverrides();
    }

    // Initialize Flutter bindings
    WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

    // Set transparent status bar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );

    // Load environment variables, initialize localization and local storage
    await Future.wait([
      dotenv.load(fileName: ".env"),
      EasyLocalization.ensureInitialized(),
      localStorage.init(),
      ThemeLoader.loadTheme(),
    ]);

    // Initialize app settings, connectivity service and API client
    appSettings.initialize();

    // For development convenience: if no user exists, create a dummy user
    // so the app navigates to Home during local development.
    if (environment != Environment.production &&
        !localStorage.exists(localStorage.userKey)) {
      await localStorage.save(localStorage.userKey, {
        'id': 'dev_user',
        'name': 'Developer',
      });
    }
  }

  /// Dispose all services and cleanup resources
  ///
  /// Should be called when the app is terminating
  void dispose() {
    appSettings.dispose();
  }
}

class _MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
