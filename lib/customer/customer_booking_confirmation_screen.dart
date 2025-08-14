// lib/customer/customer_booking_confirmation_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';

class CustomerBookingConfirmationScreen extends StatelessWidget {
  final String salonName;
  final String serviceName;
  final String price;
  final DateTime selectedDate;
  final String selectedTime;

  const CustomerBookingConfirmationScreen({
    super.key,
    required this.salonName,
    required this.serviceName,
    required this.price,
    required this.selectedDate,
    required this.selectedTime,
  });

  @override
  Widget build(BuildContext context) {
    return CustomerScaffold(
      currentIndex: 0,
      appBarTitle: 'Booking Confirmed',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              Icons.check_circle,
              color: Colors.green.shade700,
              size: 100,
            ),
            const SizedBox(height: 16),
            Text(
              'Your booking has been confirmed!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Salon: $salonName'),
                    Text('Service: $serviceName'),
                    Text('Price: ₹$price'),
                    Text(
                        'Date & Time: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year} at $selectedTime'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Get.toNamed('/c/home');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Go to Home',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
      showGreenFooter: true,
    );
  }
}
