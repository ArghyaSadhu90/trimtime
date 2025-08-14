// lib/common/common_welcome_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/trimtime_logo.dart';

class CommonWelcomeScreen extends StatefulWidget {
  const CommonWelcomeScreen({super.key});

  @override
  State<CommonWelcomeScreen> createState() => _CommonWelcomeScreenState();
}

class _CommonWelcomeScreenState extends State<CommonWelcomeScreen> {
  @override
  void initState() {
    super.initState();
    _checkUserStatus();
  }

  Future<void> _checkUserStatus() async {
    await Future.delayed(const Duration(seconds: 2)); // Splash delay
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // No logged in user, go to home anyway for testing
      Get.offAllNamed('/c/home');
      return;
    }

    try {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(user.uid).get();

      if (!doc.exists) {
        Get.offAllNamed('/c/home');
        return;
      }

      final data = doc.data()!;
      final userRole = data['role'] ?? '';
      if (userRole == 'customer') {
        Get.offAllNamed('/c/home');
      } else if (userRole == 'owner') {
        Get.offAllNamed('/o/dashboard');
      } else {
        Get.offAllNamed('/c/home');
      }
    } catch (e) {
      print("Error fetching user data: $e");
      Get.offAllNamed('/c/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade900, // Dark green background
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            TrimTimeLogo(size: 100),
            SizedBox(height: 20),
            Text(
              'Welcome to TrimTime',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Your seamless booking experience starts here',
              style: TextStyle(fontSize: 16, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
