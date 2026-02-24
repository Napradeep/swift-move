import 'package:equatable/equatable.dart';

// --- Driver Availability BLoC ---

abstract class DriverEvent extends Equatable {
  const DriverEvent();
  @override
  List<Object?> get props => [];
}

class ToggleAvailabilityEvent extends DriverEvent {
  const ToggleAvailabilityEvent();
}

class LoadDriverProfileEvent extends DriverEvent {
  final String driverId;
  const LoadDriverProfileEvent(this.driverId);
  @override
  List<Object?> get props => [driverId];
}

class UpdateDriverLocationEvent extends DriverEvent {
  final double lat;
  final double lng;
  const UpdateDriverLocationEvent({required this.lat, required this.lng});
  @override
  List<Object?> get props => [lat, lng];
}

class LoadEarningsEvent extends DriverEvent {
  final String driverId;
  const LoadEarningsEvent(this.driverId);
  @override
  List<Object?> get props => [driverId];
}
