import 'dart:async';
import 'dart:math';
import 'package:latlong2/latlong.dart';

abstract class TrackingRepository {
  Stream<LatLng> watchDriverLocation(String driverId, LatLng destination);
  Future<void> updateDriverLocation(String driverId, LatLng location);
  Future<LatLng?> getDriverLocation(String driverId);
  void dispose();
}

class MockTrackingRepository implements TrackingRepository {
  final Map<String, LatLng> _driverLocations = {};
  final Map<String, StreamController<LatLng>> _controllers = {};
  final Map<String, Timer> _timers = {};

  @override
  Stream<LatLng> watchDriverLocation(String driverId, LatLng destination) {
    _controllers[driverId] ??= StreamController<LatLng>.broadcast();
    // Simulate driver moving toward destination
    _startLocationSimulation(driverId, destination);
    return _controllers[driverId]!.stream;
  }

  void _startLocationSimulation(String driverId, LatLng destination) {
    // Start near pickup point in Karur
    var currentLat = 10.9601 + (Random().nextDouble() * 0.02 - 0.01);
    var currentLng = 78.0766 + (Random().nextDouble() * 0.02 - 0.01);

    _timers[driverId]?.cancel();
    _timers[driverId] = Timer.periodic(const Duration(seconds: 3), (timer) {
      // Move slightly toward destination each tick
      currentLat += (destination.latitude - currentLat) * 0.05;
      currentLng += (destination.longitude - currentLng) * 0.05;
      final newLocation = LatLng(currentLat, currentLng);
      _driverLocations[driverId] = newLocation;
      _controllers[driverId]?.add(newLocation);

      // Stop when close enough
      final dist = const Distance().as(
        LengthUnit.Meter,
        newLocation,
        destination,
      );
      if (dist < 50) timer.cancel();
    });
  }

  @override
  Future<void> updateDriverLocation(String driverId, LatLng location) async {
    _driverLocations[driverId] = location;
    _controllers[driverId]?.add(location);
  }

  @override
  Future<LatLng?> getDriverLocation(String driverId) async {
    return _driverLocations[driverId];
  }

  @override
  void dispose() {
    for (final t in _timers.values) t.cancel();
    for (final c in _controllers.values) c.close();
    _timers.clear();
    _controllers.clear();
  }
}
