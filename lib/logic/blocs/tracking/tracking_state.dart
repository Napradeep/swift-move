import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

abstract class TrackingState extends Equatable {
  const TrackingState();
  @override
  List<Object?> get props => [];
}

class TrackingIdle extends TrackingState {
  const TrackingIdle();
}

class TrackingActive extends TrackingState {
  final String driverId;
  final LatLng driverLocation;
  final LatLng destination;
  final double distanceRemaining; // in km

  const TrackingActive({
    required this.driverId,
    required this.driverLocation,
    required this.destination,
    this.distanceRemaining = 0.0,
  });

  @override
  List<Object?> get props => [
        driverId,
        driverLocation.latitude,
        driverLocation.longitude,
        distanceRemaining,
      ];
}

class TrackingError extends TrackingState {
  final String message;
  const TrackingError(this.message);
  @override
  List<Object?> get props => [message];
}
