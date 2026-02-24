import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/user_model.dart';
import '../../data/models/driver_model.dart';
import '../../data/models/booking_model.dart';
import '../../core/constants/app_constants.dart';

class HiveInit {
  HiveInit._();

  static Future<void> initialize() async {
    await Hive.initFlutter();
    _registerAdapters();
    await _openBoxes();
  }

  static void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DriverModelAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(BookingModelAdapter());
    }
  }

  static Future<void> _openBoxes() async {
    await Hive.openBox<UserModel>(AppConstants.userBox);
    await Hive.openBox<DriverModel>(AppConstants.driverBox);
    await Hive.openBox<BookingModel>(AppConstants.bookingBox);
    await Hive.openBox(AppConstants.settingsBox);
  }

  static Future<void> closeBoxes() async {
    await Hive.close();
  }

  static Future<void> clearAll() async {
    await Hive.box<UserModel>(AppConstants.userBox).clear();
    await Hive.box<DriverModel>(AppConstants.driverBox).clear();
    await Hive.box<BookingModel>(AppConstants.bookingBox).clear();
  }
}
