import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart';

class OwnerPaymentScreen extends StatelessWidget {
  const OwnerPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Methods'),
        backgroundColor: Colors.green.shade900,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.qr_code, color: Colors.green),
            title: const Text('UPI QR Code'),
            subtitle: const Text('View or upload your QR'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to UPI QR Upload or View Screen
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet, color: Colors.green),
            title: const Text('UPI ID'),
            subtitle: const Text('Enter or update your UPI ID'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to UPI ID entry screen
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.attach_money, color: Colors.green),
            title: const Text('Bank Transfer Info'),
            subtitle: const Text('Set bank account details'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Bank info screen (optional)
            },
          ),
        ],
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 4),
    );
  }
}
