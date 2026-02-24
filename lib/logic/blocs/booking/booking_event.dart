import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';
import '../../../data/models/vehicle_model.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();
  @override
  List<Object?> get props => [];
}

class SetPickupEvent extends BookingEvent {
  final LatLng position;
  final String address;
  const SetPickupEvent({required this.position, required this.address});
  @override
  List<Object?> get props => [position.latitude, position.longitude, address];
}

class SetDropEvent extends BookingEvent {
  final LatLng position;
  final String address;
  const SetDropEvent({required this.position, required this.address});
  @override
  List<Object?> get props => [position.latitude, position.longitude, address];
}

class SelectVehicleEvent extends BookingEvent {
  final VehicleModel vehicle;
  const SelectVehicleEvent(this.vehicle);
  @override
  List<Object?> get props => [vehicle.id];
}

class SetScheduleEvent extends BookingEvent {
  final DateTime? scheduledAt;
  const SetScheduleEvent(this.scheduledAt);
  @override
  List<Object?> get props => [scheduledAt];
}

class ConfirmBookingEvent extends BookingEvent {
  final String userId;
  final String paymentMethod;
  final String? goodsDescription;
  const ConfirmBookingEvent({
    required this.userId,
    this.paymentMethod = 'cash',
    this.goodsDescription,
  });
  @override
  List<Object?> get props => [userId, paymentMethod];
}

class CancelBookingEvent extends BookingEvent {
  final String bookingId;
  const CancelBookingEvent(this.bookingId);
  @override
  List<Object?> get props => [bookingId];
}

class LoadBookingHistoryEvent extends BookingEvent {
  final String userId;
  const LoadBookingHistoryEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}

class ResetBookingEvent extends BookingEvent {
  const ResetBookingEvent();
}
