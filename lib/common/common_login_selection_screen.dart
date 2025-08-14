import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonLoginSelectionScreen extends StatelessWidget {
  const CommonLoginSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Login Method'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.toNamed('/login/mobile'),
              child: const Text('Login with Mobile'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.toNamed('/login/email'),
              child: const Text('Login with Email'),
            ),
          ],
        ),
      ),
    );
  }
}
