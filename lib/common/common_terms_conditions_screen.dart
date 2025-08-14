import 'package:flutter/material.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            '''
Welcome to TrimTime!

By using our app, you agree to the following terms:

1. Bookings are subject to salon availability.
2. You must arrive on time or your booking may be auto-cancelled.
3. Payment can be made online or offline as per salon choice.
4. TrimTime is not liable for service quality, pricing, or disputes.
5. Salon owners must update service lists and timings regularly.
6. Any abusive behavior, misuse, or fraudulent bookings may lead to account suspension.

These terms are subject to change. Please review them periodically.

For any queries, please contact our support.

Thank you for using TrimTime.
            ''',
            style: TextStyle(fontSize: 14),
          ),
        ),
      ),
    );
  }
}