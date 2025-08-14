import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'owner_bottom_navbar.dart'; // Adjust path if needed
import 'owner_booking_requests_screen.dart';
import 'owner_booking_history_screen.dart';

class OwnerAppointmentsScreen extends StatelessWidget {
  const OwnerAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Appointments"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Get.to(() => const OwnerBookingRequestsScreen());
              },
              icon: const Icon(Icons.pending_actions),
              label: const Text("Booking Requests"),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Get.to(() => const OwnerBookingHistoryScreen());
              },
              icon: const Icon(Icons.history),
              label: const Text("Booking History"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 1), // Change index if needed
    );
  }
}
