import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starter_kit/core/routing/routes.dart';

class BottomTabs extends StatelessWidget {
  const BottomTabs({super.key});

  int _getCurrentIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;

    switch (location) {
      case PageRoutes.appointment:
        return 0;
      case PageRoutes.location:
        return 1;
      case PageRoutes.home:
        return 2;
      case PageRoutes.orders:
        return 3;
      case PageRoutes.profile:
        return 4;
      default:
        return 2;
    }
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(PageRoutes.appointment);
        break;
      case 1:
        context.go(PageRoutes.location);
        break;
      case 2:
        context.go(PageRoutes.home);
        break;
      case 3:
        context.go(PageRoutes.orders);
        break;
      case 4:
        context.go(PageRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _getCurrentIndex(context),
      onTap: (index) => _onTap(context, index),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today),
          label: 'Appointment',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Location'),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'Orders',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
