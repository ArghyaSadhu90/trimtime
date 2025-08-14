import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'owner_edit_employee.dart';
import 'owner_add_employee.dart';
import 'owner_bottom_navbar.dart';

class OwnerEmployeeListScreen extends StatelessWidget {
  const OwnerEmployeeListScreen({super.key});

  final List<Map<String, String>> dummyEmployees = const [
    {
      "name": "Amit",
      "role": "Hair Stylist",
    },
    {
      "name": "Sneha",
      "role": "Beautician",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee List"),
        backgroundColor: Colors.green.shade900,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.amber),
            onPressed: () {
              Get.to(() => const OwnerAddEmployeeScreen());
            },
            tooltip: 'Add Employee',
          )
        ],
      ),
      body: ListView.builder(
        itemCount: dummyEmployees.length,
        itemBuilder: (context, index) {
          final employee = dummyEmployees[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(employee['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(employee['role']!),
              trailing: Icon(Icons.edit, color: Colors.amber),
              onTap: () {
                Get.to(() => OwnerEditEmployeeScreen(
                      employeeName: employee['name']!,
                      role: employee['role']!,
                    ));
              },
            ),
          );
        },
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 1),
    );
  }
}
