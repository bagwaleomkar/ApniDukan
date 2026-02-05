import 'package:flutter/material.dart';

/// App color constants following Material 3 design
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2E7D32); // Deep green
  static const Color primaryLight = Color(0xFF4CAF50); // Light green
  static const Color primaryDark = Color(0xFF1B5E20); // Dark green
  
  // Accent Colors
  static const Color accent = Color(0xFFFF9800); // Light orange
  static const Color accentLight = Color(0xFFFFB74D);
  
  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  // Order Status Colors
  static const Color pending = Color(0xFFFF9800);
  static const Color accepted = Color(0xFF2196F3);
  static const Color delivered = Color(0xFF4CAF50);
  static const Color rejected = Color(0xFFF44336);
}
