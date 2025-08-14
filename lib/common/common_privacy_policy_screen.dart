import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            '''
At TrimTime, your privacy is important to us.

1. We collect your name, contact, and booking details to offer personalized services.
2. Your data is securely stored and never shared with third parties without consent.
3. Location is used only to show nearby salons and is not tracked beyond that.
4. We may send important service-related notifications and updates.
5. Salon owners also agree to keep customer data confidential.
6. We do not store payment data — UPI/QR details are handled securely.

By using the app, you consent to our privacy practices.

For any concerns, contact our team at privacy@trimtime.app.
            ''',
            style: TextStyle(fontSize: 14),
          ),
        ),
      ),
    );
  }
}
