import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'owner_dashboard_screen.dart';
import 'owner_appointments_screen.dart'; // <- Appointments menu screen
import 'owner_account_screen.dart';

class OwnerBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const OwnerBottomNavBar({
    Key? key,
    required this.currentIndex,
  }) : super(key: key);

  void _onItemTapped(int index) {
    // If tapping the current tab, we still "refresh" by reloading that screen
    if (index == currentIndex) {
      switch (index) {
        case 0:
          Get.offAll(() => const OwnerDashboardScreen());
          break;
        case 1:
          Get.offAll(() => const OwnerAppointmentsScreen());
          break;
        case 2:
          Get.offAll(() => const OwnerAccountScreen());
          break;
      }
      return;
    }

    // Navigate to new tab
    switch (index) {
      case 0:
        Get.offAll(() => const OwnerDashboardScreen());
        break;
      case 1:
        Get.offAll(() => const OwnerAppointmentsScreen()); // ✅ Appointments tab
        break;
      case 2:
        Get.offAll(() => const OwnerAccountScreen());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: _onItemTapped,
      backgroundColor: Colors.white,
      selectedItemColor: Colors.green.shade900,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today),
          label: 'Appointments',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          label: 'Account',
        ),
      ],
    );
  }
}
