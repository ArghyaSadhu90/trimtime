import 'package:flutter/material.dart';

class TrimTimeLogo extends StatelessWidget {
  final double size;
  const TrimTimeLogo({super.key, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Clock background
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.shade100,
                border: Border.all(
                  color: Colors.green.shade900,
                  width: 3,
                ),
              ),
              child: Icon(
                Icons.access_time,
                size: size * 0.6,
                color: Colors.green.shade700,
              ),
            ),
            // Scissor overlay
            Positioned(
              bottom: -4,
              right: -4,
              child: Icon(
                Icons.content_cut,
                size: size * 0.5,
                color: Colors.green.shade900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'TrimTime',
          style: TextStyle(
            fontSize: size * 0.3,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade900,
          ),
        ),
      ],
    );
  }
}
