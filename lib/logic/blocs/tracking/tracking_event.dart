import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

abstract class TrackingEvent extends Equatable {
  const TrackingEvent();
  @override
  List<Object?> get props => [];
}

class StartTrackingEvent extends TrackingEvent {
  final String driverId;
  final LatLng destination;
  const StartTrackingEvent({required this.driverId, required this.destination});
  @override
  List<Object?> get props => [driverId];
}

class UpdateDriverLocationEvent extends TrackingEvent {
  final LatLng location;
  const UpdateDriverLocationEvent(this.location);
  @override
  List<Object?> get props => [location.latitude, location.longitude];
}

class StopTrackingEvent extends TrackingEvent {
  const StopTrackingEvent();
}
