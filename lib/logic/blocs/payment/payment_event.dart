import 'package:equatable/equatable.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();
  @override
  List<Object?> get props => [];
}

class InitiatePaymentEvent extends PaymentEvent {
  final String bookingId;
  final String userId;
  final double amount;
  final double gstAmount;
  final String method; // 'online' | 'cash'

  const InitiatePaymentEvent({
    required this.bookingId,
    required this.userId,
    required this.amount,
    required this.gstAmount,
    required this.method,
  });
  @override
  List<Object?> get props => [bookingId, method];
}

class PaymentSuccessEvent extends PaymentEvent {
  final String paymentId;
  final String razorpayPaymentId;
  const PaymentSuccessEvent({
    required this.paymentId,
    required this.razorpayPaymentId,
  });
  @override
  List<Object?> get props => [paymentId, razorpayPaymentId];
}

class PaymentFailureEvent extends PaymentEvent {
  final String reason;
  const PaymentFailureEvent(this.reason);
  @override
  List<Object?> get props => [reason];
}

class ResetPaymentEvent extends PaymentEvent {
  const ResetPaymentEvent();
}
