import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart';

class OwnerEditEmployeeScreen extends StatelessWidget {
  final String employeeName;
  final String role;
  const OwnerEditEmployeeScreen({
    super.key,
    required this.employeeName,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: employeeName);
    final roleController = TextEditingController(text: role);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Employee'),
        backgroundColor: Colors.green.shade900, // Deep green appbar
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Employee Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(labelText: 'Phone Number'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(labelText: 'Role'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement update employee logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700, // Golden button
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 1),
    );
  }
}
