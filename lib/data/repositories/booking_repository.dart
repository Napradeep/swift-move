import '../models/booking_model.dart';

abstract class BookingRepository {
  Future<BookingModel> createBooking(BookingModel booking);
  Future<BookingModel?> getActiveBooking(String userId);
  Future<List<BookingModel>> getBookingHistory(String userId);
  Future<BookingModel> updateBookingStatus(String bookingId, String status);
  Future<void> cancelBooking(String bookingId);
  Future<BookingModel> submitRating(
      String bookingId, double rating, String? comment);
  Stream<BookingModel> watchBooking(String bookingId);
}
