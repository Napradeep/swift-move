import 'dart:math';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

class AppUtils {
  AppUtils._();

  /// Haversine formula — returns distance in kilometers
  static double calculateDistance(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) {
    const double earthRadius = 6371.0;
    final dLat = _toRadians(endLat - startLat);
    final dLng = _toRadians(endLng - startLng);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(startLat)) *
            cos(_toRadians(endLat)) *
            sin(dLng / 2) *
            sin(dLng / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  static double _toRadians(double degree) => degree * pi / 180;

  /// Calculate fare based on vehicle type and distance
  static double calculateFare(String vehicleId, double distanceKm) {
    final base = AppConstants.baseFare[vehicleId] ?? 80.0;
    final perKm = AppConstants.farePerKm[vehicleId] ?? 18.0;
    final rawFare = base + (perKm * distanceKm);
    return double.parse(rawFare.toStringAsFixed(2));
  }

  /// Calculate GST
  static double calculateGst(double fare) {
    return double.parse((fare * AppConstants.gstRate).toStringAsFixed(2));
  }

  /// Total fare with GST
  static double totalWithGst(double fare) {
    return double.parse((fare + calculateGst(fare)).toStringAsFixed(2));
  }

  /// Estimate ETA in minutes (avg logistics speed: 25 km/h in city)
  static int estimateEta(double distanceKm, {double avgSpeedKmh = 25.0}) {
    if (distanceKm <= 0) return 5;
    final hours = distanceKm / avgSpeedKmh;
    final minutes = (hours * 60).ceil();
    return minutes < 5 ? 5 : minutes;
  }

  /// Format distance nicely
  static String formatDistance(double distanceKm) {
    if (distanceKm < 1.0) {
      return '${(distanceKm * 1000).toStringAsFixed(0)} m';
    }
    return '${distanceKm.toStringAsFixed(1)} km';
  }

  /// Format ETA
  static String formatEta(int minutes) {
    if (minutes < 60) return '$minutes min';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m == 0 ? '${h}h' : '${h}h ${m}min';
  }

  /// Format currency in INR
  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  /// Format date
  static String formatDate(DateTime dt) =>
      DateFormat('dd MMM yyyy, hh:mm a').format(dt);

  /// Format short date
  static String formatShortDate(DateTime dt) =>
      DateFormat('dd MMM yyyy').format(dt);

  /// Validate Indian phone number
  static bool isValidPhone(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');
    return RegExp(r'^[6-9]\d{9}$').hasMatch(cleaned);
  }

  /// Generate unique ID
  static String generateId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rng = Random.secure();
    const prefix = 'SM';
    final suffix =
        List.generate(8, (_) => chars[rng.nextInt(chars.length)]).join();
    return '$prefix$suffix';
  }

  /// Booking status display label
  static String bookingStatusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Searching for driver...';
      case 'accepted':
        return 'Driver assigned';
      case 'arrived':
        return 'Driver arrived';
      case 'picked_up':
        return 'Goods picked up';
      case 'in_progress':
        return 'On the way';
      case 'completed':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }
}
