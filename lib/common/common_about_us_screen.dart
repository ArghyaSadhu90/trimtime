import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: primaryColor,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            'TrimTime is a platform designed to simplify salon bookings for both customers and salon owners. '
            'Our goal is to bring convenience, efficiency, and transparency to the grooming industry.\n\n'
            'With TrimTime, customers can discover salons, view services, check time slots, and book appointments in seconds. '
            'Salon owners can manage their schedule, accept bookings, and grow their business with ease.',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
