import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/models/vehicle_model.dart';

abstract class BookingState extends Equatable {
  const BookingState();
  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingDraftState extends BookingState {
  final LatLng? pickupPosition;
  final String? pickupAddress;
  final LatLng? dropPosition;
  final String? dropAddress;
  final VehicleModel? selectedVehicle;
  final double distanceKm;
  final double estimatedFare;
  final int etaMinutes;
  final DateTime? scheduledAt;

  const BookingDraftState({
    this.pickupPosition,
    this.pickupAddress,
    this.dropPosition,
    this.dropAddress,
    this.selectedVehicle,
    this.distanceKm = 0.0,
    this.estimatedFare = 0.0,
    this.etaMinutes = 0,
    this.scheduledAt,
  });

  bool get isReadyToConfirm =>
      pickupPosition != null && dropPosition != null && selectedVehicle != null;

  BookingDraftState copyWith({
    LatLng? pickupPosition,
    String? pickupAddress,
    LatLng? dropPosition,
    String? dropAddress,
    VehicleModel? selectedVehicle,
    double? distanceKm,
    double? estimatedFare,
    int? etaMinutes,
    DateTime? scheduledAt,
  }) {
    return BookingDraftState(
      pickupPosition: pickupPosition ?? this.pickupPosition,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      dropPosition: dropPosition ?? this.dropPosition,
      dropAddress: dropAddress ?? this.dropAddress,
      selectedVehicle: selectedVehicle ?? this.selectedVehicle,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedFare: estimatedFare ?? this.estimatedFare,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      scheduledAt: scheduledAt,
    );
  }

  @override
  List<Object?> get props => [
        pickupAddress,
        dropAddress,
        selectedVehicle?.id,
        distanceKm,
        estimatedFare,
        etaMinutes,
        scheduledAt,
      ];
}

class BookingLoading extends BookingState {
  const BookingLoading();
}

class BookingConfirmedState extends BookingState {
  final BookingModel booking;
  const BookingConfirmedState(this.booking);
  @override
  List<Object?> get props => [booking.id, booking.status];
}

class BookingHistoryLoaded extends BookingState {
  final List<BookingModel> bookings;
  const BookingHistoryLoaded(this.bookings);
  @override
  List<Object?> get props => [bookings.length];
}

class BookingError extends BookingState {
  final String message;
  const BookingError(this.message);
  @override
  List<Object?> get props => [message];
}
