import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart'; // your exact owner navbar path
import '../widgets/owner_footer.dart'; // your exact owner footer path

class OwnerScreenScaffold extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final Function(int) onTap;

  const OwnerScreenScaffold({
    required this.child,
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: child),
          const OwnerFooter(),
        ],
      ),
      bottomNavigationBar: OwnerBottomNavBar(
        currentIndex: currentIndex,
        onTap: onTap,
      ),
    );
  }
}
