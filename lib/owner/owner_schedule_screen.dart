import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart';

class OwnerScheduleScreen extends StatelessWidget {
  const OwnerScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todayBookings = [
      {'time': '10:00 AM', 'customer': 'Ritika', 'service': 'Hair Spa'},
      {'time': '12:30 PM', 'customer': 'Arjun', 'service': 'Beard Trim'},
      {'time': '3:00 PM', 'customer': 'Sneha', 'service': 'Facial'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Today\'s Schedule'),
        backgroundColor: Colors.green.shade900,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: todayBookings.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final booking = todayBookings[index];
          return ListTile(
            leading: const Icon(Icons.access_time, color: Colors.green),
            title: Text('${booking['time']} - ${booking['customer']}'),
            subtitle: Text('Service: ${booking['service']}'),
            trailing: IconButton(
              icon: const Icon(Icons.arrow_forward_ios, color: Colors.green),
              onPressed: () {
                // TODO: Navigate to booking detail screen if needed
              },
            ),
          );
        },
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 2),
    );
  }
}
