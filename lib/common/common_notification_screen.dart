import 'package:flutter/material.dart';

class CommonNotificationScreen extends StatelessWidget {
  const CommonNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Booking Confirmed',
        'subtitle': 'Your booking at Elegance Salon is confirmed for 4:00 PM.',
        'time': '2h ago',
      },
      {
        'title': 'New Offer',
        'subtitle': 'Flat 20% off on all services this weekend!',
        'time': '5h ago',
      },
      {
        'title': 'Reminder',
        'subtitle': 'Your appointment is in 1 hour.',
        'time': '1d ago',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: Icon(
                Icons.notifications,
                color: Theme.of(context).primaryColor,
              ),
              title: Text(item['title']),
              subtitle: Text(item['subtitle']),
              trailing: Text(
                item['time'],
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          );
        },
      ),
    );
  }
}
