import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart';

class OwnerMyEarningsScreen extends StatelessWidget {
  const OwnerMyEarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyEarnings = [
      {'date': '2025-08-03', 'amount': '₹500', 'service': 'Haircut'},
      {'date': '2025-08-02', 'amount': '₹300', 'service': 'Shave'},
      {'date': '2025-08-01', 'amount': '₹700', 'service': 'Facial'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Earnings'),
        backgroundColor: Colors.green.shade900,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyEarnings.length,
        itemBuilder: (context, index) {
          final earning = dummyEarnings[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(
                earning['service']!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Date: ${earning['date']}'),
              trailing: Text(
                earning['amount']!,
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 3),
    );
  }
}
