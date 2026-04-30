import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

class BottomTabs extends StatelessWidget {
  const BottomTabs({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  int _getCurrentIndex() {
    return navigationShell.currentIndex;
  }

  void _onTap(int index) {
    navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    const iconColor = Colors.black;
    const activeColor = Colors.blue;
    const iconSize = 25.0;
    const labelFontSize = 10.0;

    return BottomNavigationBar(
      currentIndex: _getCurrentIndex(),
      onTap: _onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: activeColor,
      selectedFontSize: labelFontSize,
      unselectedFontSize: labelFontSize,
      selectedLabelStyle: TextStyle(
        fontSize: labelFontSize,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: labelFontSize,
        fontWeight: FontWeight.normal,
      ),

      // backgroundColor: Colors.redAccent.shade200,

      // enableFeedback: true,
      items: [
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedAppointment01,
            color: _getCurrentIndex() == 0 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Appointment',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedMapsSearch,
            color: _getCurrentIndex() == 1 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Location',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedHome01,
            color: _getCurrentIndex() == 2 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedShoppingCartCheck02,
            color: _getCurrentIndex() == 3 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Orders',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedUserStar02,
            color: _getCurrentIndex() == 4 ? activeColor : iconColor,
            size: iconSize,
          ),
          label: 'Profile',
        ),
      ],
    );
  }
}
