import 'package:equatable/equatable.dart';
import '../../../data/models/driver_model.dart';
import '../../../data/models/payment_model.dart';

abstract class DriverState extends Equatable {
  const DriverState();
  @override
  List<Object?> get props => [];
}

class DriverInitial extends DriverState {
  const DriverInitial();
}

class DriverLoading extends DriverState {
  const DriverLoading();
}

class DriverProfileLoaded extends DriverState {
  final DriverModel driver;
  const DriverProfileLoaded(this.driver);
  @override
  List<Object?> get props => [driver.id, driver.isOnline];
}

class DriverEarningsLoaded extends DriverState {
  final List<EarningModel> earnings;
  final double todayEarnings;
  final double weeklyEarnings;
  final int totalTrips;
  const DriverEarningsLoaded({
    required this.earnings,
    required this.todayEarnings,
    required this.weeklyEarnings,
    required this.totalTrips,
  });
  @override
  List<Object?> get props => [todayEarnings, totalTrips];
}

class DriverError extends DriverState {
  final String message;
  const DriverError(this.message);
  @override
  List<Object?> get props => [message];
}
