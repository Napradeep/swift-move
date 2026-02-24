import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/booking_model.dart';
import '../../core/constants/app_constants.dart';

class BookingBox {
  BookingBox._();

  static Box<BookingModel> get _box =>
      Hive.box<BookingModel>(AppConstants.bookingBox);

  static Future<void> saveBooking(BookingModel booking) async {
    await _box.put(booking.id, booking);
  }

  static List<BookingModel> getBookingHistory() {
    return _box.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static BookingModel? getBooking(String id) {
    return _box.get(id);
  }

  static Future<void> deleteBooking(String id) async {
    await _box.delete(id);
  }

  static Future<void> clearHistory() async {
    await _box.clear();
  }
}
