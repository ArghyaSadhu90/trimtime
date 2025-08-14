import 'package:flutter/material.dart';

class AppTheme {
  // Primary colors
  static const Color primaryGreen = Color(0xFF00897B); // Updated to teal[600]
  static const Color goldenButton = Color(0xFFBFA046); // warm gold

  // Background colors
  static const Color backgroundColor = Colors.white;
  static const Color lightGreenBackground = Color(0xFFE0F2F1); // lighter teal shade approx

  // Text styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryGreen,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle bodyTextStyle = TextStyle(
    fontSize: 16,
    color: Colors.black87,
  );

  // ThemeData to be used in MaterialApp
  static ThemeData get themeData {
    return ThemeData(
      primaryColor: primaryGreen,
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryGreen,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: goldenButton,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
          shadowColor: Colors.amberAccent,
          minimumSize: const Size(double.infinity, 50),
          textStyle: buttonTextStyle,
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: headingStyle,   // Updated for Flutter 3+ compatibility
        bodyLarge: bodyTextStyle,
        labelLarge: buttonTextStyle,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryGreen),
        ),
        prefixIconColor: primaryGreen,
      ),
    );
  }
}
