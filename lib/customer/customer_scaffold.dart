// lib/widgets/customer_scaffold.dart
import 'package:flutter/material.dart';
import '../widgets/trimtime_logo.dart';

class CustomerScaffold extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final PreferredSizeWidget? appBar;
  final String? appBarTitle;
  final bool showGreenFooter;
  final Widget? floatingActionButton;
  final void Function(int index)? onTap;

  const CustomerScaffold({
    super.key,
    required this.child,
    required this.currentIndex,
    this.appBar,
    this.appBarTitle,
    this.showGreenFooter = true,
    this.floatingActionButton,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar ??
          (appBarTitle != null
              ? AppBar(
                  title: Text(appBarTitle!),
                  centerTitle: true,
                  backgroundColor: Colors.green.shade900, // Correct dark green
                  foregroundColor: Colors.white,
                  toolbarHeight: 60, // Adjusted height
                )
              : null),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.green.shade900, // Dark green header
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                SizedBox(width: 10),
                TrimTimeLogo(size: 50),
                Text(
                  'Welcome',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SizedBox(width: 10),
              ],
            ),
          ),
          Expanded(child: child),
          if (showGreenFooter)
            Container(
              width: double.infinity,
              color: Colors.green.shade100, // Light green footer
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: const Center(
                child: Text(
                  'TrimTime • look good, feel better',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green.shade900,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'My Bookings'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle), label: 'Account'),
        ],
      ),
    );
  }
}
