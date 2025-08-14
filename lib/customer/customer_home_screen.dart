import 'package:flutter/material.dart';
import '../customer/customer_screen_scaffold.dart'; // Centralized scaffold
import '../widgets/salon_card.dart'; // Your salon card widget
import '../widgets/popular_service_card.dart'; // Popular services widget

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomerScreenScaffold(
      title: 'Home',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search salons or services',
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Popular Services Section
            const Text(
              'Popular Services',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  PopularServiceCard(serviceName: 'Haircut'),
                  PopularServiceCard(serviceName: 'Beard Trim'),
                  PopularServiceCard(serviceName: 'Facial'),
                  PopularServiceCard(serviceName: 'Massage'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Quick Book Section
            const Text(
              'Quick Book',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  SalonCard(
                    salonName: 'Salon A',
                    address: 'MG Road, Asansol',
                    rating: 4.5,
                  ),
                  SalonCard(
                    salonName: 'Salon B',
                    address: 'Station Road, Asansol',
                    rating: 4.2,
                  ),
                  SalonCard(
                    salonName: 'Salon C',
                    address: 'City Center, Asansol',
                    rating: 4.0,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
