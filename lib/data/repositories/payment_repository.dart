import '../models/payment_model.dart';

abstract class PaymentRepository {
  Future<PaymentModel> initiatePayment({
    required String bookingId,
    required String userId,
    required double amount,
    required double gstAmount,
    required String method,
  });
  Future<PaymentModel> confirmPayment(
      String paymentId, String razorpayPaymentId);
  Future<PaymentModel?> getPayment(String paymentId);
  Future<List<PaymentModel>> getPaymentHistory(String userId);
}

class MockPaymentRepository implements PaymentRepository {
  final List<PaymentModel> _payments = [];

  @override
  Future<PaymentModel> initiatePayment({
    required String bookingId,
    required String userId,
    required double amount,
    required double gstAmount,
    required String method,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final payment = PaymentModel(
      id: 'PAY${DateTime.now().millisecondsSinceEpoch}',
      bookingId: bookingId,
      userId: userId,
      amount: amount,
      gstAmount: gstAmount,
      totalAmount: amount + gstAmount,
      method: method,
      status: method == 'cash' ? 'success' : 'pending',
      razorpayOrderId: method == 'online'
          ? 'order_${DateTime.now().millisecondsSinceEpoch}'
          : null,
      createdAt: DateTime.now(),
      completedAt: method == 'cash' ? DateTime.now() : null,
    );
    _payments.add(payment);
    return payment;
  }

  @override
  Future<PaymentModel> confirmPayment(
      String paymentId, String razorpayPaymentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final idx = _payments.indexWhere((p) => p.id == paymentId);
    if (idx < 0) throw Exception('Payment not found');
    final updated = _payments[idx].copyWith(
      status: 'success',
      razorpayPaymentId: razorpayPaymentId,
      completedAt: DateTime.now(),
    );
    _payments[idx] = updated;
    return updated;
  }

  @override
  Future<PaymentModel?> getPayment(String paymentId) async {
    try {
      return _payments.firstWhere((p) => p.id == paymentId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<PaymentModel>> getPaymentHistory(String userId) async {
    return _payments.where((p) => p.userId == userId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}
