import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/user_model.dart';
import '../../core/constants/app_constants.dart';

class UserBox {
  UserBox._();

  static Box<UserModel> get _box => Hive.box<UserModel>(AppConstants.userBox);

  static Future<void> saveUser(UserModel user) async {
    await _box.put('current_user', user);
  }

  static UserModel? getUser() {
    return _box.get('current_user');
  }

  static Future<void> deleteUser() async {
    await _box.delete('current_user');
  }

  static bool get isLoggedIn => getUser() != null;
}
