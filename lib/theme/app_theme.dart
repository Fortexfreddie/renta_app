import 'package:flutter/material.dart';

class AppTheme {
  // Defines the overall light theme for the app
  static ThemeData lightTheme = ThemeData(
    // Sets the default background color for all screens
    scaffoldBackgroundColor: Colors.white,

    // Defines the main (primary) color used across widgets
    primaryColor: const Color(0xFF2B2B2B),

    // Sets a global font family for all text in the app
    fontFamily: 'Poppins',

    // Customizes how all AppBars look by default
    appBarTheme: const AppBarTheme(
      // App bar background color
      backgroundColor: Colors.white,
      // Removes the default shadow under the AppBar
      elevation: 0,
      // Sets the default color for back icons, menu icons, etc.
      iconTheme: IconThemeData(color: Colors.black),
      // Default style for the AppBar title text
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    ),

    // Defines the app’s color scheme (used by buttons, highlights, etc.)
    colorScheme: ColorScheme.fromSwatch().copyWith(
      // Main brand color
      primary: const Color(0xFF2B2B2B),
      // Accent or secondary color
      secondary: const Color(0xFF5D5FEF),
    ),
  );
}
