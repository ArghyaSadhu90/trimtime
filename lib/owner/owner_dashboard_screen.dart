import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'owner_booking_requests_screen.dart';
import 'owner_employee_list.dart';
import 'owner_schedule_screen.dart';
import 'owner_my_earnings_screen.dart';
import 'owner_account_screen.dart';
import 'owner_bottom_navbar.dart';  // Import the owner footer widget

class OwnerDashboardScreen extends StatelessWidget {
  const OwnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dashboardItems = [
      {
        'title': 'Appointments',
        'icon': Icons.calendar_today,
        'screen': const OwnerBookingRequestsScreen(),
      },
      {
        'title': 'Manage Staff',
        'icon': Icons.people,
        'screen': const OwnerEmployeeListScreen(),
      },
      {
        'title': 'Time Slots',
        'icon': Icons.schedule,
        'screen': const OwnerScheduleScreen(),
      },
      {
        'title': 'Earnings',
        'icon': Icons.account_balance_wallet,
        'screen': const OwnerMyEarningsScreen(),
      },
      {
        'title': 'My Profile',
        'icon': Icons.person,
        'screen': const OwnerAccountScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Salon Dashboard"),
        backgroundColor: Colors.green.shade900,  // Deep green color
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dashboardItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final item = dashboardItems[index];
          return GestureDetector(
            onTap: () => Get.to(() => item['screen']),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item['icon'], size: 40, color: Colors.green.shade700),
                  const SizedBox(height: 10),
                  Text(item['title'], style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 0), // Owner footer with Dashboard selected
    );
  }
}
