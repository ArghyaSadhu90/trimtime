import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'How can we help you?',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.phone, color: Colors.green),
            title: const Text('Call Us'),
            subtitle: const Text('+91 7602091989'),
            onTap: () {
              // TODO: Add call functionality
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.email, color: Colors.green),
            title: const Text('Email Us'),
            subtitle: const Text('support@trimtime.in'),
            onTap: () {
              // TODO: Add email functionality
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.message, color: Colors.green),
            title: const Text('Chat with Support'),
            onTap: () {
              // TODO: Add chat integration
            },
          ),
        ],
      ),
    );
  }
}
