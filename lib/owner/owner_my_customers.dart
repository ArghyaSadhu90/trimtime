import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart';

class MyCustomersScreen extends StatelessWidget {
  const MyCustomersScreen({super.key});

  final List<Map<String, String>> _dummyCustomers = const [
    {"name": "Amit Sharma", "phone": "9876543210"},
    {"name": "Priya Das", "phone": "9087654321"},
    {"name": "Rohit Roy", "phone": "9123456780"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Customers'),
        backgroundColor: Colors.green.shade900,
      ),
      body: ListView.builder(
        itemCount: _dummyCustomers.length,
        itemBuilder: (context, index) {
          final customer = _dummyCustomers[index];
          return ListTile(
            leading: const Icon(Icons.person, color: Colors.amber),
            title: Text(customer['name']!, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('Phone: ${customer['phone']}'),
          );
        },
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 4),
    );
  }
}
