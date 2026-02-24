import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/driver_model.dart';
import '../../core/constants/app_constants.dart';

class DriverBox {
  DriverBox._();

  static Box<DriverModel> get _box =>
      Hive.box<DriverModel>(AppConstants.driverBox);

  static Future<void> saveDriver(DriverModel driver) async {
    await _box.put('current_driver', driver);
  }

  static DriverModel? getDriver() {
    return _box.get('current_driver');
  }

  static Future<void> deleteDriver() async {
    await _box.delete('current_driver');
  }

  static bool get isDriverLoggedIn => getDriver() != null;
}
