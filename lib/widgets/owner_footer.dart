import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../owner/owner_dashboard_screen.dart';
import '../owner/owner_booking_requests_screen.dart';
import '../owner/owner_booking_history_screen.dart'; // <-- new screen you will create
import '../owner/owner_account_screen.dart';

class OwnerFooter extends StatelessWidget {
  final int currentIndex;

  const OwnerFooter({
    Key? key,
    required this.currentIndex,
  }) : super(key: key);

  void _onItemTapped(int index) {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        Get.offAll(() => const OwnerDashboardScreen());
        break;
      case 1:
        Get.offAll(() => const OwnerBookingRequestsScreen());
        break;
      case 2:
        Get.offAll(() => const OwnerBookingHistoryScreen());
        break;
      case 3:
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
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today),
          label: 'Requests',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          label: 'Account',
        ),
      ],
    );
  }
}
