// lib/customer/customer_salon_details_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';

class CustomerSalonDetailsScreen extends StatefulWidget {
  final String salonName;
  final String salonAddress;
  final String salonImageUrl;

  const CustomerSalonDetailsScreen({
    super.key,
    required this.salonName,
    required this.salonAddress,
    this.salonImageUrl = '',
  });

  @override
  State<CustomerSalonDetailsScreen> createState() =>
      _CustomerSalonDetailsScreenState();
}

class _CustomerSalonDetailsScreenState
    extends State<CustomerSalonDetailsScreen> {
  List<Map<String, dynamic>> salonServices = [
    {'id': '1', 'name': 'Hair Cut', 'price': 200, 'selected': false},
    {'id': '2', 'name': 'Shave', 'price': 100, 'selected': false},
    {'id': '3', 'name': 'Facial', 'price': 300, 'selected': false},
  ];

  void toggleServiceSelection(int index) {
    setState(() {
      salonServices[index]['selected'] = !salonServices[index]['selected'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomerScaffold(
      currentIndex: 0,
      showGreenFooter: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Salon Image
            if (widget.salonImageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.salonImageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16),
            Text(
              widget.salonName,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.salonAddress,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            // Services
            const Text(
              'Available Services',
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Column(
              children: salonServices.asMap().entries.map((entry) {
                int idx = entry.key;
                Map<String, dynamic> service = entry.value;
                return CheckboxListTile(
                  title: Text(
                    '${service['name']} - ₹${service['price']}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  value: service['selected'],
                  onChanged: (_) => toggleServiceSelection(idx),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            // Placeholder for Map or Location
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                  child: Icon(
                Icons.map,
                size: 60,
                color: Colors.grey,
              )),
            ),
            const SizedBox(height: 16),
            // Continue Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to Time Slot screen
                  Get.toNamed('/c/select-slot',
                      arguments: {'salonName': widget.salonName});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Select Time Slot',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
