class PaymentModel {
  final String id;
  final String bookingId;
  final String userId;
  final double amount;
  final double gstAmount;
  final double totalAmount;
  final String method; // 'online' | 'cash'
  final String status; // 'pending' | 'success' | 'failed' | 'refunded'
  final String? razorpayOrderId;
  final String? razorpayPaymentId;
  final DateTime createdAt;
  final DateTime? completedAt;

  const PaymentModel({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.amount,
    required this.gstAmount,
    required this.totalAmount,
    required this.method,
    required this.status,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    required this.createdAt,
    this.completedAt,
  });

  bool get isSuccess => status == 'success';
  bool get isCash => method == 'cash';

  PaymentModel copyWith({
    String? status,
    String? razorpayPaymentId,
    DateTime? completedAt,
  }) {
    return PaymentModel(
      id: id,
      bookingId: bookingId,
      userId: userId,
      amount: amount,
      gstAmount: gstAmount,
      totalAmount: totalAmount,
      method: method,
      status: status ?? this.status,
      razorpayOrderId: razorpayOrderId,
      razorpayPaymentId: razorpayPaymentId ?? this.razorpayPaymentId,
      createdAt: createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'bookingId': bookingId,
        'userId': userId,
        'amount': amount,
        'gstAmount': gstAmount,
        'totalAmount': totalAmount,
        'method': method,
        'status': status,
        'razorpayOrderId': razorpayOrderId,
        'razorpayPaymentId': razorpayPaymentId,
        'createdAt': createdAt.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
      };

  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
        id: json['id'],
        bookingId: json['bookingId'],
        userId: json['userId'],
        amount: json['amount']?.toDouble() ?? 0.0,
        gstAmount: json['gstAmount']?.toDouble() ?? 0.0,
        totalAmount: json['totalAmount']?.toDouble() ?? 0.0,
        method: json['method'] ?? 'cash',
        status: json['status'] ?? 'pending',
        razorpayOrderId: json['razorpayOrderId'],
        razorpayPaymentId: json['razorpayPaymentId'],
        createdAt: DateTime.parse(json['createdAt']),
        completedAt: json['completedAt'] != null
            ? DateTime.parse(json['completedAt'])
            : null,
      );
}

class EarningModel {
  final String driverId;
  final DateTime date;
  final double amount;
  final int tripCount;
  final double totalDistance;

  const EarningModel({
    required this.driverId,
    required this.date,
    required this.amount,
    required this.tripCount,
    required this.totalDistance,
  });

  Map<String, dynamic> toJson() => {
        'driverId': driverId,
        'date': date.toIso8601String(),
        'amount': amount,
        'tripCount': tripCount,
        'totalDistance': totalDistance,
      };

  factory EarningModel.fromJson(Map<String, dynamic> json) => EarningModel(
        driverId: json['driverId'],
        date: DateTime.parse(json['date']),
        amount: json['amount']?.toDouble() ?? 0.0,
        tripCount: json['tripCount'] ?? 0,
        totalDistance: json['totalDistance']?.toDouble() ?? 0.0,
      );
}
