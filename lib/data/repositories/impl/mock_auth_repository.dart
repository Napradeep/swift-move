import 'package:hive/hive.dart';
import '../auth_repository.dart';
import '../../models/user_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_utils.dart';

class MockAuthRepository implements AuthRepository {
  final Box<UserModel> _userBox;

  MockAuthRepository(this._userBox);

  @override
  Future<void> sendOtp(String phone) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // In production: call backend to send OTP via Twilio/MSG91
  }

  @override
  Future<UserModel> verifyOtp(String phone, String otp, {String? role}) async {
    await Future.delayed(const Duration(seconds: 1));
    if (otp != AppConstants.devOtp) {
      throw Exception('Invalid OTP. Use ${AppConstants.devOtp} for testing.');
    }
    // Check if existing user
    UserModel user;
    try {
      user = _userBox.values.firstWhere((u) => u.phone == phone);
      // Update role if changed
      if (role != null && user.role != role) {
        user = user.copyWith(role: role);
      }
    } catch (_) {
      user = _createNewUser(phone, role);
    }

    await _userBox.put(user.id, user);
    return user;
  }

  UserModel _createNewUser(String phone, String? role) => UserModel(
        id: AppUtils.generateId(),
        name: role == 'driver' ? 'Driver User' : 'Customer User',
        phone: phone,
        createdAt: DateTime.now(),
        role: role ?? 'customer',
      );

  @override
  Future<void> logout() async {
    // Optionally clear session token from Hive settings box
    final settingsBox = Hive.box(AppConstants.settingsBox);
    await settingsBox.delete('current_user_id');
  }

  @override
  UserModel? getLoggedInUser() {
    final settingsBox = Hive.box(AppConstants.settingsBox);
    final userId = settingsBox.get('current_user_id');
    if (userId == null) return null;
    return _userBox.get(userId);
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await _userBox.put(user.id, user);
    final settingsBox = Hive.box(AppConstants.settingsBox);
    await settingsBox.put('current_user_id', user.id);
  }
}
