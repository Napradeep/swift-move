import 'package:flutter_bloc/flutter_bloc.dart';
import 'driver_event.dart';
import 'driver_state.dart';
import '../../../data/models/driver_model.dart';
import '../../../data/models/payment_model.dart';
import '../../../core/constants/app_constants.dart';

class DriverBloc extends Bloc<DriverEvent, DriverState> {
  DriverModel? _driver;

  DriverBloc() : super(const DriverInitial()) {
    on<LoadDriverProfileEvent>(_onLoadProfile);
    on<ToggleAvailabilityEvent>(_onToggleAvailability);
    on<UpdateDriverLocationEvent>(_onUpdateLocation);
    on<LoadEarningsEvent>(_onLoadEarnings);
  }

  Future<void> _onLoadProfile(
    LoadDriverProfileEvent event,
    Emitter<DriverState> emit,
  ) async {
    emit(const DriverLoading());
    // Mock driver profile — replace with API call
    _driver = DriverModel(
      id: event.driverId,
      name: 'Murugan V.',
      phone: '9876543210',
      vehicleType: 'mini_truck',
      vehicleNumber: 'TN 45 AB 1234',
      currentLat: AppConstants.defaultLat,
      currentLng: AppConstants.defaultLng,
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      vehicleModel: 'Tata Ace',
      rating: 4.8,
      totalTrips: 312,
    );
    emit(DriverProfileLoaded(_driver!));
  }

  Future<void> _onToggleAvailability(
    ToggleAvailabilityEvent event,
    Emitter<DriverState> emit,
  ) async {
    if (_driver == null) return;
    _driver = _driver!.copyWith(isOnline: !_driver!.isOnline);
    emit(DriverProfileLoaded(_driver!));
  }

  Future<void> _onUpdateLocation(
    UpdateDriverLocationEvent event,
    Emitter<DriverState> emit,
  ) async {
    if (_driver == null) return;
    _driver = _driver!.copyWith(
      currentLat: event.lat,
      currentLng: event.lng,
    );
    // In production: send location to backend via Socket.IO
  }

  Future<void> _onLoadEarnings(
    LoadEarningsEvent event,
    Emitter<DriverState> emit,
  ) async {
    emit(const DriverLoading());
    // Mock earnings data
    final now = DateTime.now();
    final earnings = List.generate(7, (i) {
      final day = now.subtract(Duration(days: i));
      return EarningModel(
        driverId: event.driverId,
        date: day,
        amount: 450.0 + (i * 85.0),
        tripCount: 3 + i,
        totalDistance: 25.0 + (i * 6.0),
      );
    });
    final today = earnings.first.amount;
    final weekly = earnings.fold<double>(0, (sum, e) => sum + e.amount);
    final trips = earnings.fold<int>(0, (sum, e) => sum + e.tripCount);
    emit(DriverEarningsLoaded(
      earnings: earnings,
      todayEarnings: today,
      weeklyEarnings: weekly,
      totalTrips: trips,
    ));
  }
}
