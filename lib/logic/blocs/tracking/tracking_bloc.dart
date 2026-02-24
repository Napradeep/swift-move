import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'tracking_event.dart';
import 'tracking_state.dart';
import '../../../data/repositories/tracking_repository.dart';
import '../../../core/utils/app_utils.dart';

class TrackingBloc extends Bloc<TrackingEvent, TrackingState> {
  final TrackingRepository _trackingRepository;
  StreamSubscription<LatLng>? _locationSubscription;

  TrackingBloc({required TrackingRepository trackingRepository})
      : _trackingRepository = trackingRepository,
        super(const TrackingIdle()) {
    on<StartTrackingEvent>(_onStartTracking);
    on<UpdateDriverLocationEvent>(_onUpdateLocation);
    on<StopTrackingEvent>(_onStopTracking);
  }

  Future<void> _onStartTracking(
    StartTrackingEvent event,
    Emitter<TrackingState> emit,
  ) async {
    await _locationSubscription?.cancel();
    _locationSubscription = _trackingRepository
        .watchDriverLocation(event.driverId, event.destination)
        .listen(
          (location) => add(UpdateDriverLocationEvent(location)),
          onError: (e) => add(const StopTrackingEvent()),
        );
    // Emit initial active state
    final initialLoc =
        await _trackingRepository.getDriverLocation(event.driverId) ??
            LatLng(10.9601, 78.0766);
    final dist = AppUtils.calculateDistance(
      initialLoc.latitude,
      initialLoc.longitude,
      event.destination.latitude,
      event.destination.longitude,
    );
    emit(TrackingActive(
      driverId: event.driverId,
      driverLocation: initialLoc,
      destination: event.destination,
      distanceRemaining: dist,
    ));
  }

  Future<void> _onUpdateLocation(
    UpdateDriverLocationEvent event,
    Emitter<TrackingState> emit,
  ) async {
    final current = state;
    if (current is TrackingActive) {
      final dist = AppUtils.calculateDistance(
        event.location.latitude,
        event.location.longitude,
        current.destination.latitude,
        current.destination.longitude,
      );
      emit(TrackingActive(
        driverId: current.driverId,
        driverLocation: event.location,
        destination: current.destination,
        distanceRemaining: dist,
      ));
    }
  }

  Future<void> _onStopTracking(
    StopTrackingEvent event,
    Emitter<TrackingState> emit,
  ) async {
    await _locationSubscription?.cancel();
    _locationSubscription = null;
    _trackingRepository.dispose();
    emit(const TrackingIdle());
  }

  @override
  Future<void> close() async {
    await _locationSubscription?.cancel();
    _trackingRepository.dispose();
    return super.close();
  }
}
