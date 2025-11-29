import 'package:flutter/material.dart';

class AppConstants {
  // API Base URL (Replace with your actual API)
  static const String baseUrl = 'https://api.foodash.com';
  
  // Razorpay Keys (Replace with your actual keys)
  static const String razorpayKeyId = 'rzp_test_your_key_id';
  static const String razorpayKeySecret = 'your_key_secret';
  
  // Google Maps API Key (Replace with your actual key)
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
  
  // App Info
  static const String appName = 'Foodash';
  static const String appVersion = '1.0.0';
}

class AppColors {
  static const Color primary = Color(0xFFFF6B35);
  static const Color secondary = Color(0xFFF7931E);
  static const Color accent = Color(0xFFFFD23F);
  static const Color dark = Color(0xFF1A1A2E);
  static const Color light = Color(0xFFF5F5F5);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFA726);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  
  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppStyles {
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double padding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  static BoxShadow cardShadow = BoxShadow(
    color: Colors.black.withOpacity(0.08),
    blurRadius: 10,
    offset: const Offset(0, 4),
  );
  
  static BorderRadius defaultBorderRadius = BorderRadius.circular(borderRadius);
}
