import 'package:flutter_bloc/flutter_bloc.dart';
import 'payment_event.dart';
import 'payment_state.dart';
import '../../../data/repositories/payment_repository.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository _paymentRepository;

  PaymentBloc({required PaymentRepository paymentRepository})
      : _paymentRepository = paymentRepository,
        super(const PaymentInitial()) {
    on<InitiatePaymentEvent>(_onInitiatePayment);
    on<PaymentSuccessEvent>(_onPaymentSuccess);
    on<PaymentFailureEvent>(_onPaymentFailure);
    on<ResetPaymentEvent>(_onReset);
  }

  Future<void> _onInitiatePayment(
    InitiatePaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(const PaymentLoading());
    try {
      final payment = await _paymentRepository.initiatePayment(
        bookingId: event.bookingId,
        userId: event.userId,
        amount: event.amount,
        gstAmount: event.gstAmount,
        method: event.method,
      );
      if (payment.isCash || payment.isSuccess) {
        emit(PaymentSuccessState(payment));
      } else {
        // Razorpay — UI will launch Razorpay SDK
        emit(PaymentPendingRazorpay(payment));
      }
    } catch (e) {
      emit(PaymentFailedState(e.toString()));
    }
  }

  Future<void> _onPaymentSuccess(
    PaymentSuccessEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(const PaymentLoading());
    try {
      final payment = await _paymentRepository.confirmPayment(
        event.paymentId,
        event.razorpayPaymentId,
      );
      emit(PaymentSuccessState(payment));
    } catch (e) {
      emit(PaymentFailedState(e.toString()));
    }
  }

  Future<void> _onPaymentFailure(
    PaymentFailureEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentFailedState(event.reason));
  }

  Future<void> _onReset(
    ResetPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(const PaymentInitial());
  }
}
