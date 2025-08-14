import 'package:flutter/material.dart';
import '../widgets/owner_footer.dart';

class OwnerAccountScreen extends StatelessWidget {
  const OwnerAccountScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dummy owner account info - you can replace with your real data/widgets
    return Scaffold(
      appBar: AppBar(
        title: const Text('Owner Account'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Salon Owner!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Owner Name'),
              subtitle: const Text('John Doe'),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: const Text('owner@example.com'),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Phone Number'),
              subtitle: const Text('+91 9876543210'),
            ),
            // Add more fields as needed
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Add logout or edit profile logic here
                },
                child: const Text('Logout'),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OwnerFooter(currentIndex: 4), // Account tab selected
    );
  }
}
