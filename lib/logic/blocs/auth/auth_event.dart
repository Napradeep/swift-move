import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class SendOtpEvent extends AuthEvent {
  final String phone;
  const SendOtpEvent(this.phone);
  @override
  List<Object?> get props => [phone];
}

class VerifyOtpEvent extends AuthEvent {
  final String phone;
  final String otp;
  final String? role;
  const VerifyOtpEvent({required this.phone, required this.otp, this.role});
  @override
  List<Object?> get props => [phone, otp, role];
}

class CheckAuthEvent extends AuthEvent {
  const CheckAuthEvent();
}

class LogoutEvent extends AuthEvent {
  const LogoutEvent();
}
