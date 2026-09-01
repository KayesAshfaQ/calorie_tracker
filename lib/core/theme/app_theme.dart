import 'package:flutter/material.dart';

class AppTheme {
  // Brand Colors
  static const Color primaryGreen = Color(0xFF93C93E);
  static const Color scaffoldBackground = Color(0xFFF7F8FA);
  
  // Macronutrient Colors
  static const Color carbColor = Color(0xFFE84C3D); // Red
  static const Color proteinColor = Color(0xFFF39C12); // Orange
  static const Color fatColor = Color(0xFF3498DB); // Blue
  
  // Neutral Colors
  static const Color textDark = Color(0xFF2C3E50);
  static const Color textLight = Color(0xFF95A5A6);
  static const Color cardWhite = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
      scaffoldBackgroundColor: scaffoldBackground,
      useMaterial3: true,
      fontFamily: 'Roboto', // Using default for now, can be updated later
    );
  }
}
