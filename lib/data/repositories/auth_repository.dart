import '../models/user_model.dart';

abstract class AuthRepository {
  Future<void> sendOtp(String phone);
  Future<UserModel> verifyOtp(String phone, String otp, {String? role});
  Future<void> logout();
  UserModel? getLoggedInUser();
  Future<void> saveUser(UserModel user);
}
