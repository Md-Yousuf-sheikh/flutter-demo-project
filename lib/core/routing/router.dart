import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:starter_kit/modules/appointment/appointment_screen.dart';
import 'package:starter_kit/modules/location/location_screen.dart';
import 'package:starter_kit/modules/orders/orders_screen.dart';
import 'package:starter_kit/modules/profile/profile_screen.dart';
import '../helpers/local_storage.dart';
import '../../modules/home/home_screen.dart';
import '../utils/constants.dart';
import '../utils/enums/environment_enum.dart';
import '../widgets/common/bottom_tab.dart';
import 'routes.dart';

class AppRouter {
  static final GoRouter instance = GoRouter(
    initialLocation: PageRoutes.root,
    debugLogDiagnostics: kDebugMode,
    redirect: _globalRedirect,
    routes: _routes,
    errorBuilder: _errorBuilder,
  );

  /// Global redirect for authentication and initial routing
  static String? _globalRedirect(BuildContext context, GoRouterState state) {
    final isOnHome = state.matchedLocation == PageRoutes.home;
    final userIsNotLoggedIn = !localStorage.exists(localStorage.userKey);

    // Handle root redirect
    if (state.matchedLocation == PageRoutes.root) {
      return userIsNotLoggedIn ? PageRoutes.login : PageRoutes.home;
    }

    // Prevent going to home if first launch
    if (isOnHome && userIsNotLoggedIn) {
      return PageRoutes.login;
    }

    return null; // No redirect needed
  }

  /// Route definitions
  static final List<RouteBase> _routes = [
    // Landing routes
    GoRoute(path: PageRoutes.root, redirect: (context, state) => null),
    GoRoute(
      path: PageRoutes.login,
      name: AppRoutes.login,
      builder: (context, state) => const Scaffold(),
    ),

    // Main app with bottom navigation
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return Scaffold(
          body: navigationShell,
          bottomNavigationBar: BottomTabs(navigationShell: navigationShell),
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: PageRoutes.home,
              name: AppRoutes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: PageRoutes.appointment,
              name: AppRoutes.appointment,
              builder: (context, state) => const AppointmentScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: PageRoutes.location,
              name: AppRoutes.location,
              builder: (context, state) => const LocationScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: PageRoutes.orders,
              name: AppRoutes.orders,
              builder: (context, state) => const OrdersScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: PageRoutes.profile,
              name: AppRoutes.profile,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ];

  /// Error page builder
  static Widget _errorBuilder(BuildContext context, GoRouterState state) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '404',
              style: Theme.of(context).textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              environment == Environment.production
                  ? 'pageNotFound'.tr()
                  : state.error?.message ?? 'pageNotFound'.tr(),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            ElevatedButton(
              onPressed: () => context.canPop()
                  ? context.pop()
                  : context.go(PageRoutes.root),
              child: Text('goBack'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
