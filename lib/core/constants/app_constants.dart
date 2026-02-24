import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'SwiftMove';
  static const String appVersion = '1.0.0';

  // Default City: Karur, Tamil Nadu
  static const double defaultLat = 10.9601;
  static const double defaultLng = 78.0766;
  static const double defaultZoom = 14.0;

  // Map
  static const String osmTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  static const String osmUserAgent = 'SwiftMoveApp/1.0';

  // OSRM Routing (free, no key required)
  static const String osrmBaseUrl = 'https://router.project-osrm.org/route/v1';

  // API Base URL (replace with real backend when ready)
  static const String apiBaseUrl = 'http://localhost:3000/api';

  // Mock OTP for dev
  static const String devOtp = '123456';

  // Hive Box Names
  static const String userBox = 'user_box';
  static const String driverBox = 'driver_box';
  static const String bookingBox = 'booking_box';
  static const String settingsBox = 'settings_box';

  // Fare Config (per km in INR)
  static const Map<String, double> farePerKm = {
    'bike': 8.0,
    'mini_truck': 18.0,
    'tempo': 25.0,
  };

  static const Map<String, double> baseFare = {
    'bike': 30.0,
    'mini_truck': 80.0,
    'tempo': 120.0,
  };

  // Vehicle Config
  static const List<Map<String, dynamic>> vehicleTypes = [
    {
      'id': 'bike',
      'name': 'Bike',
      'subtitle': 'Parcels & small items',
      'capacity': 'Upto 20 kg',
      'icon': 'assets/icons/bike.png',
      'farePerKm': 8.0,
      'baseFare': 30.0,
    },
    {
      'id': 'mini_truck',
      'name': 'Mini Truck',
      'subtitle': 'Furniture & appliances',
      'capacity': 'Upto 750 kg',
      'icon': 'assets/icons/mini_truck.png',
      'farePerKm': 18.0,
      'baseFare': 80.0,
    },
    {
      'id': 'tempo',
      'name': 'Tempo',
      'subtitle': 'Office & home shifting',
      'capacity': 'Upto 1500 kg',
      'icon': 'assets/icons/tempo.png',
      'farePerKm': 25.0,
      'baseFare': 120.0,
    },
  ];

  // GST Rate
  static const double gstRate = 0.18;

  // Colors
  static const Color primaryOrange = Color(0xFFFF6B35);
  static const Color navyBlue = Color(0xFF1B2A4A);
  static const Color successGreen = Color(0xFF2ECB75);
  static const Color errorRed = Color(0xFFE74C3C);
  static const Color surfaceLight = Color(0xFFF8F9FB);
}
