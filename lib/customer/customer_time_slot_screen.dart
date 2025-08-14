// lib/customer/customer_time_slot_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';
import 'customer_booking_summary_screen.dart';

class CustomerTimeSlotScreen extends StatefulWidget {
  final String salonName;
  final String serviceName;
  final String price;

  const CustomerTimeSlotScreen({
    Key? key,
    required this.salonName,
    required this.serviceName,
    required this.price,
  }) : super(key: key);

  @override
  State<CustomerTimeSlotScreen> createState() => _CustomerTimeSlotScreenState();
}

class _CustomerTimeSlotScreenState extends State<CustomerTimeSlotScreen> {
  DateTime selectedDate = DateTime.now();
  TimeOfDay? selectedTime;

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void _proceedToSummary() {
    if (selectedTime == null) {
      Get.snackbar('Select Time', 'Please select a time slot',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    Get.to(() => CustomerBookingSummaryScreen(
          salonName: widget.salonName,
          serviceName: widget.serviceName,
          price: widget.price,
          selectedDate: selectedDate,
          selectedTime: '${selectedTime!.hour}:${selectedTime!.minute}',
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
            Text(widget.salonName,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Service: ${widget.serviceName}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickDate,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                'Select Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _pickTime,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                selectedTime == null
                    ? 'Select Time'
                    : 'Selected Time: ${selectedTime!.format(context)}',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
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
              onPressed: _proceedToSummary,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Proceed to Booking Summary',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
