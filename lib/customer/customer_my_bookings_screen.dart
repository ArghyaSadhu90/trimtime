import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';
import '../theme/theme.dart';

class CustomerMyBookingsScreen extends StatelessWidget {
  const CustomerMyBookingsScreen({super.key});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _onFooterTap(int index) {
    switch (index) {
      case 0:
        Get.offAllNamed('/c/home');
        break;
      case 1:
        Get.offAllNamed('/c/account');
        break;
      case 2:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> bookings = [
      {
        'salon': 'Looks Salon',
        'service': 'Haircut',
        'date': '5 Aug',
        'time': '4:00 PM',
        'status': 'Confirmed'
      },
      {
        'salon': 'Toni & Guy',
        'service': 'Shave',
        'date': '6 Aug',
        'time': '11:00 AM',
        'status': 'Pending'
      },
    ];

    return CustomerScaffold(
      currentIndex: 1,
      onTap: _onFooterTap,
      child: ListView.builder(
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          final status = booking['status'] ?? '';
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                '${booking['salon']} - ${booking['service']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${booking['date']} at ${booking['time']}'),
              trailing: Text(
                status,
                style: TextStyle(
                  color: _getStatusColor(status),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
