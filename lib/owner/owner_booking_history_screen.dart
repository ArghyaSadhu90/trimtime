import 'package:flutter/material.dart';

class OwnerBookingHistoryScreen extends StatelessWidget {
  const OwnerBookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking History'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Example booking history cards
          Card(
            child: ListTile(
              title: const Text('John Doe'),
              subtitle: const Text('Haircut - 10 Aug 2025, 11:00 AM'),
              trailing: const Text('Completed'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Jane Smith'),
              subtitle: const Text('Beard Trim - 9 Aug 2025, 5:00 PM'),
              trailing: const Text('Completed'),
            ),
          ),
        ],
      ),
    );
  }
}
