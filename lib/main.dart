import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/configs/app_config.dart';
import 'core/configs/theme_config.dart';
import 'core/routing/router.dart';
import 'core/services/navigation_service.dart';
import 'core/services/app_settings.dart';
import 'core/utils/constants.dart';

void main() => appConfig.init().then(
  (_) => runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('ar', 'SA')],
      startLocale: appSettings.locale,
      fallbackLocale: const Locale('en', 'US'),
      path: kTranslationsResourceUrl,
      child: const MyApp(),
    ),
  ),
);

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: SystemUiOverlay.values,
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    appConfig.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      child: ValueListenableBuilder(
        valueListenable: appSettings.themeModeNotifier,
        builder: (_, theme, __) {
          return MaterialApp.router(
            title: 'قطرات',
            scaffoldMessengerKey: navigator.scaffoldMessengerKey,
            debugShowCheckedModeBanner: false,
            themeMode: theme,
            darkTheme: themeOf(ThemeMode.dark),
            theme: themeOf(ThemeMode.light),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            routerConfig: AppRouter.instance,
          );
        },
      ),
    );
  }
}
