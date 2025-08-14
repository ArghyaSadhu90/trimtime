import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_seeder.dart';
import 'theme/theme.dart'; // Import your theme file

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDzJyJn5Sy9O8Tj1ZIwH8Drl3inIyge5ss",
        authDomain: "trimtime-be96b.firebaseapp.com",
        projectId: "trimtime-be96b",
        storageBucket: "trimtime-be96b.firebasestorage.app",
        messagingSenderId: "703367371976",
        appId: "1:703367371976:web:f07a7058a840bf7e8599fd",
      ),
    );
  } catch (e) {
    print('Firebase initialization error: $e');
  }

  await runSeeder();

  runApp(const TrimTimeApp());
}

class TrimTimeApp extends StatelessWidget {
  const TrimTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'TrimTime',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      getPages: AppRoutes.routes,
      theme: AppTheme.themeData, // Apply theme from theme.dart
      unknownRoute: GetPage(
        name: '/notfound',
        page: () => Scaffold(
          body: Center(child: Text('Route not found')),
        ),
      ),
    );
  }
}
