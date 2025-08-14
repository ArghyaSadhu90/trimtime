import 'package:flutter/material.dart';

import '../../widgets/owner_footer.dart';

class AddEditServicesScreen extends StatelessWidget {
  final bool isEditing;
  final String? serviceName;
  final String? servicePrice;

  const AddEditServicesScreen({
    super.key,
    this.isEditing = false,
    this.serviceName,
    this.servicePrice,
  });

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: serviceName ?? '');
    final priceController = TextEditingController(text: servicePrice ?? '');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Service' : 'Add Service',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade900,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Service Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Service Price (₹)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement save/update logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                isEditing ? 'Update Service' : 'Add Service',
                style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OwnerFooter(currentIndex: 3),
    );
  }
}
