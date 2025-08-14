// lib/customer/customer_booking_summary_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';
import 'customer_booking_confirmation_screen.dart';

class CustomerBookingSummaryScreen extends StatelessWidget {
  final String salonName;
  final String serviceName;
  final String price;
  final DateTime selectedDate;
  final String selectedTime;

  const CustomerBookingSummaryScreen({
    Key? key,
    required this.salonName,
    required this.serviceName,
    required this.price,
    required this.selectedDate,
    required this.selectedTime,
  }) : super(key: key);

  void _confirmBooking() {
    Get.to(() => CustomerBookingConfirmationScreen(
          salonName: salonName,
          serviceName: serviceName,
          price: price,
          selectedDate: selectedDate,
          selectedTime: selectedTime,
        ));
  }

  @override
  Widget build(BuildContext context) {
    return CustomerScaffold(
      currentIndex: 0,
      onTap: (index) {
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
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Booking Summary',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text('Salon: $salonName', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Service: $serviceName', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Price: ₹$price', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text(
                'Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Time: $selectedTime', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            // Ad space
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.amber.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: Text('Advertisement')),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _confirmBooking,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Confirm Booking',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
