import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starter_kit/core/routing/routes.dart';
import 'package:hugeicons/hugeicons.dart';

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
    const iconColor = Colors.black;
    const activeColor = Colors.blue;
    const iconSize = 25.0;
    const labelFontSize = 8.0;

    final currentIndex = _getCurrentIndex(context);

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => _onTap(context, index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: activeColor,
      selectedFontSize: labelFontSize,
      unselectedFontSize: labelFontSize,
      items: [
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedAppointment01,
            color: currentIndex == 0 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Appointment',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedMapsSearch,
            color: currentIndex == 1 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Location',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedHome01,
            color: currentIndex == 2 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedShoppingCartCheck02,
            color: currentIndex == 3 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Orders',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedUserStar02,
            color: currentIndex == 4 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Profile',
        ),
      ],
    );
  }
}
