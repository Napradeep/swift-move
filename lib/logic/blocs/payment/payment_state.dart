import 'package:equatable/equatable.dart';
import '../../../data/models/payment_model.dart';

abstract class PaymentState extends Equatable {
  const PaymentState();
  @override
  List<Object?> get props => [];
}

class PaymentInitial extends PaymentState {
  const PaymentInitial();
}

class PaymentLoading extends PaymentState {
  const PaymentLoading();
}

class PaymentPendingRazorpay extends PaymentState {
  final PaymentModel payment;
  const PaymentPendingRazorpay(this.payment);
  @override
  List<Object?> get props => [payment.id];
}

class PaymentSuccessState extends PaymentState {
  final PaymentModel payment;
  const PaymentSuccessState(this.payment);
  @override
  List<Object?> get props => [payment.id];
}

class PaymentFailedState extends PaymentState {
  final String reason;
  const PaymentFailedState(this.reason);
  @override
  List<Object?> get props => [reason];
}
