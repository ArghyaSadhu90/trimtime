import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> runSeeder() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // USERS COLLECTION
  await firestore.collection('users').doc('sampleUser').set({
    'name': 'Test User',
    'email': 'test@example.com',
    'phone': '9999999999',
    'role': 'customer',
    'createdAt': FieldValue.serverTimestamp(),
  });

  // SALONS COLLECTION
  await firestore.collection('salons').doc('sampleSalon').set({
    'name': 'StyleZone Salon',
    'ownerId': 'ownerUserId',
    'address': '123 Main Street, Asansol',
    'services': [
      {'name': 'Haircut', 'price': 100},
      {'name': 'Shave', 'price': 50},
    ],
    'rating': 4.5,
    'location': {'lat': 23.683, 'lng': 87.683},
    'createdAt': FieldValue.serverTimestamp(),
  });

  // BOOKINGS COLLECTION
  await firestore.collection('bookings').doc('sampleBooking').set({
    'userId': 'sampleUser',
    'salonId': 'sampleSalon',
    'service': 'Haircut',
    'price': 100,
    'status': 'confirmed',
    'bookingTime': FieldValue.serverTimestamp(),
  });

  print('✅ Firestore seeding completed successfully.');
}