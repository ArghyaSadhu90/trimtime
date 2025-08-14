// lib/customer/customer_account_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';

class CustomerAccountScreen extends StatelessWidget {
  const CustomerAccountScreen({super.key});

  void _onFooterTap(int index) {
    switch (index) {
      case 0:
        Get.offAllNamed('/c/home');
        break;
      case 1:
        Get.offAllNamed('/c/my-bookings');
        break;
      case 2:
        Get.offAllNamed('/c/account');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomerScaffold(
      currentIndex: 2,
      onTap: _onFooterTap,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text(
              'Account Information',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.green),
              title: const Text('Full Name'),
              subtitle: Text('John Doe'),
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Colors.orange),
                onPressed: () {
                  // Navigate to edit profile if needed
                },
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.green),
              title: const Text('Email'),
              subtitle: Text('john.doe@example.com'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('Mobile Number'),
              subtitle: Text('+91 9876543210'),
            ),
            const Divider(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Logout logic
                Get.offAllNamed('/welcome');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
