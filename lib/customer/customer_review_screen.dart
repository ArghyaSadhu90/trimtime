// lib/customer/customer_review_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../customer/customer_scaffold.dart';

class CustomerReviewScreen extends StatefulWidget {
  final String bookingId;
  final String salonName;

  const CustomerReviewScreen({
    Key? key,
    required this.bookingId,
    required this.salonName,
  }) : super(key: key);

  @override
  State<CustomerReviewScreen> createState() => _CustomerReviewScreenState();
}

class _CustomerReviewScreenState extends State<CustomerReviewScreen> {
  double rating = 0;
  final TextEditingController reviewController = TextEditingController();

  void _onFooterTap(int index) {
    switch (index) {
      case 0:
        Get.offAllNamed('/c/home');
        break;
      case 1:
        Get.offAllNamed('/c/account');
        break;
      case 2:
        Get.offAllNamed('/c/my-bookings');
        break;
    }
  }

  void _submitReview() {
    if (rating == 0 || reviewController.text.isEmpty) {
      Get.snackbar(
        'Incomplete',
        'Please provide rating and review',
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
      return;
    }
    // Submit logic here (Firestore or API)
    Get.snackbar(
      'Success',
      'Your review has been submitted!',
      backgroundColor: Colors.green.shade400,
      colorText: Colors.white,
    );
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return CustomerScaffold(
      currentIndex: 0,
      onTap: _onFooterTap,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Review ${widget.salonName}',
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
            ),
            const SizedBox(height: 16),
            const Text(
              'Rate your experience:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    Icons.star,
                    color: rating > index ? Colors.amber : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      rating = index + 1.0;
                    });
                  },
                );
              }),
            ),
            const SizedBox(height: 16),
            const Text(
              'Write your review:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: reviewController,
              maxLines: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                hintText: 'Share your experience...',
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _submitReview,
                child: const Text(
                  'Submit Review',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
