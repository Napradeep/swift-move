import 'dart:async';
import 'package:hive/hive.dart';
import '../booking_repository.dart';
import '../../models/booking_model.dart';

class MockBookingRepository implements BookingRepository {
  final Box<BookingModel> _bookingBox;
  final Map<String, StreamController<BookingModel>> _controllers = {};

  MockBookingRepository(this._bookingBox);

  @override
  Future<BookingModel> createBooking(BookingModel booking) async {
    await Future.delayed(const Duration(milliseconds: 800));
    await _bookingBox.put(booking.id, booking);
    _simulateDriverAssignment(booking);
    return booking;
  }

  void _simulateDriverAssignment(BookingModel booking) {
    Future.delayed(const Duration(seconds: 3), () {
      final updated = booking.copyWith(
        driverId: 'DRV001',
        status: 'accepted',
      );
      _bookingBox.put(updated.id, updated);
      _controllers[booking.id]?.add(updated);
    });
  }

  @override
  Future<BookingModel?> getActiveBooking(String userId) async {
    try {
      return _bookingBox.values.firstWhere(
        (b) =>
            b.userId == userId &&
            b.status != 'completed' &&
            b.status != 'cancelled',
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<BookingModel>> getBookingHistory(String userId) async {
    return _bookingBox.values.where((b) => b.userId == userId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<BookingModel> updateBookingStatus(
      String bookingId, String status) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final booking = _bookingBox.get(bookingId);
    if (booking == null) throw Exception('Booking not found');
    final updated = booking.copyWith(
      status: status,
      completedAt: status == 'completed' ? DateTime.now() : null,
    );
    await _bookingBox.put(bookingId, updated);
    _controllers[bookingId]?.add(updated);
    return updated;
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    await updateBookingStatus(bookingId, 'cancelled');
  }

  @override
  Future<BookingModel> submitRating(
      String bookingId, double rating, String? comment) async {
    final booking = _bookingBox.get(bookingId);
    if (booking == null) throw Exception('Booking not found');
    final updated = booking.copyWith(
      rating: rating,
      reviewComment: comment,
    );
    await _bookingBox.put(bookingId, updated);
    return updated;
  }

  @override
  Stream<BookingModel> watchBooking(String bookingId) {
    _controllers[bookingId] ??= StreamController<BookingModel>.broadcast();
    return _controllers[bookingId]!.stream;
  }

  void dispose() {
    for (final ctrl in _controllers.values) {
      ctrl.close();
    }
  }
}
