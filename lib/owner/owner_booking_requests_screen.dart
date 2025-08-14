import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'owner_booking_details_screen.dart';
import '../../widgets/owner_footer.dart';

class OwnerBookingRequestsScreen extends StatelessWidget {
  const OwnerBookingRequestsScreen({super.key});

  final List<Map<String, String>> dummyAppointments = const [
    {
      "bookingId": "BK123456",
      "customerName": "Rahul",
      "service": "Haircut",
      "time": "2:00 PM",
      "date": "2025-08-06",
    },
    {
      "bookingId": "BK123457",
      "customerName": "Priya",
      "service": "Hair Spa",
      "time": "3:30 PM",
      "date": "2025-08-06",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Requests"),
        backgroundColor: Colors.green.shade900,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: dummyAppointments.length,
        itemBuilder: (context, index) {
          final appt = dummyAppointments[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text("${appt['customerName']} - ${appt['service']}"),
              subtitle: Text("${appt['date']} at ${appt['time']}"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Get.to(() => OwnerBookingDetailsScreen(
                      bookingId: appt['bookingId']!,
                      customerName: appt['customerName']!,
                      service: appt['service']!,
                      time: appt['time']!,
                      date: appt['date']!,
                    ));
              },
            ),
          );
        },
      ),
      bottomNavigationBar: const OwnerFooter(currentIndex: 1),
    );
  }
}
