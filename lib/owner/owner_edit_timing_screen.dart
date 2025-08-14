import 'package:flutter/material.dart';
import 'owner_bottom_navbar.dart';

class OwnerEditTimingScreen extends StatefulWidget {
  const OwnerEditTimingScreen({super.key});

  @override
  State<OwnerEditTimingScreen> createState() => _OwnerEditTimingScreenState();
}

class _OwnerEditTimingScreenState extends State<OwnerEditTimingScreen> {
  TimeOfDay openTime = const TimeOfDay(hour: 10, minute: 0);
  TimeOfDay closeTime = const TimeOfDay(hour: 20, minute: 0);

  Future<void> _selectTime(bool isOpen) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: isOpen ? openTime : closeTime,
      builder: (context, child) {
        // To apply dark theme to the time picker dialog (optional)
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.green.shade900, // header background color
              onPrimary: Colors.white, // header text color
              onSurface: Colors.green.shade900, // body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.green.shade900, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        if (isOpen) {
          openTime = pickedTime;
        } else {
          closeTime = pickedTime;
        }
      });
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:${time.minute.toString().padLeft(2, '0')} $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Timings'),
        backgroundColor: Colors.green.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              title: const Text('Opening Time'),
              trailing: Text(_formatTime(openTime)),
              onTap: () => _selectTime(true),
            ),
            ListTile(
              title: const Text('Closing Time'),
              trailing: Text(_formatTime(closeTime)),
              onTap: () => _selectTime(false),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // TODO: Save logic here
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save Timings'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavBar(currentIndex: 1),
    );
  }
}
