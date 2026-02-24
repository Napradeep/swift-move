import 'package:hive/hive.dart';

part 'booking_model.g.dart';

enum BookingStatus {
  pending,
  accepted,
  arrived,
  pickedUp,
  inProgress,
  completed,
  cancelled
}

@HiveType(typeId: 2)
class BookingModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String? driverId;

  @HiveField(3)
  final String vehicleType;

  @HiveField(4)
  final double pickupLat;

  @HiveField(5)
  final double pickupLng;

  @HiveField(6)
  final String pickupAddress;

  @HiveField(7)
  final double dropLat;

  @HiveField(8)
  final double dropLng;

  @HiveField(9)
  final String dropAddress;

  @HiveField(10)
  final double distanceKm;

  @HiveField(11)
  final double baseFare;

  @HiveField(12)
  final double gstAmount;

  @HiveField(13)
  final double totalFare;

  @HiveField(14)
  final String status; // stored as string for Hive compatibility

  @HiveField(15)
  final String paymentMethod; // 'online' | 'cash'

  @HiveField(16)
  final bool isPaid;

  @HiveField(17)
  final DateTime createdAt;

  @HiveField(18)
  final DateTime? scheduledAt;

  @HiveField(19)
  final DateTime? completedAt;

  @HiveField(20)
  final int etaMinutes;

  @HiveField(21)
  final String? goodsDescription;

  @HiveField(22)
  final double? rating;

  @HiveField(23)
  final String? reviewComment;

  BookingModel({
    required this.id,
    required this.userId,
    this.driverId,
    required this.vehicleType,
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupAddress,
    required this.dropLat,
    required this.dropLng,
    required this.dropAddress,
    required this.distanceKm,
    required this.baseFare,
    required this.gstAmount,
    required this.totalFare,
    required this.status,
    this.paymentMethod = 'cash',
    this.isPaid = false,
    required this.createdAt,
    this.scheduledAt,
    this.completedAt,
    required this.etaMinutes,
    this.goodsDescription,
    this.rating,
    this.reviewComment,
  });

  BookingStatus get bookingStatus {
    switch (status) {
      case 'pending':
        return BookingStatus.pending;
      case 'accepted':
        return BookingStatus.accepted;
      case 'arrived':
        return BookingStatus.arrived;
      case 'picked_up':
        return BookingStatus.pickedUp;
      case 'in_progress':
        return BookingStatus.inProgress;
      case 'completed':
        return BookingStatus.completed;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }

  BookingModel copyWith({
    String? driverId,
    String? status,
    bool? isPaid,
    DateTime? completedAt,
    double? rating,
    String? reviewComment,
  }) {
    return BookingModel(
      id: id,
      userId: userId,
      driverId: driverId ?? this.driverId,
      vehicleType: vehicleType,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      pickupAddress: pickupAddress,
      dropLat: dropLat,
      dropLng: dropLng,
      dropAddress: dropAddress,
      distanceKm: distanceKm,
      baseFare: baseFare,
      gstAmount: gstAmount,
      totalFare: totalFare,
      status: status ?? this.status,
      paymentMethod: paymentMethod,
      isPaid: isPaid ?? this.isPaid,
      createdAt: createdAt,
      scheduledAt: scheduledAt,
      completedAt: completedAt ?? this.completedAt,
      etaMinutes: etaMinutes,
      goodsDescription: goodsDescription,
      rating: rating ?? this.rating,
      reviewComment: reviewComment ?? this.reviewComment,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'driverId': driverId,
        'vehicleType': vehicleType,
        'pickupLat': pickupLat,
        'pickupLng': pickupLng,
        'pickupAddress': pickupAddress,
        'dropLat': dropLat,
        'dropLng': dropLng,
        'dropAddress': dropAddress,
        'distanceKm': distanceKm,
        'baseFare': baseFare,
        'gstAmount': gstAmount,
        'totalFare': totalFare,
        'status': status,
        'paymentMethod': paymentMethod,
        'isPaid': isPaid,
        'createdAt': createdAt.toIso8601String(),
        'scheduledAt': scheduledAt?.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
        'etaMinutes': etaMinutes,
        'goodsDescription': goodsDescription,
        'rating': rating,
        'reviewComment': reviewComment,
      };

  factory BookingModel.fromJson(Map<String, dynamic> json) => BookingModel(
        id: json['id'],
        userId: json['userId'],
        driverId: json['driverId'],
        vehicleType: json['vehicleType'],
        pickupLat: json['pickupLat']?.toDouble() ?? 0.0,
        pickupLng: json['pickupLng']?.toDouble() ?? 0.0,
        pickupAddress: json['pickupAddress'] ?? '',
        dropLat: json['dropLat']?.toDouble() ?? 0.0,
        dropLng: json['dropLng']?.toDouble() ?? 0.0,
        dropAddress: json['dropAddress'] ?? '',
        distanceKm: json['distanceKm']?.toDouble() ?? 0.0,
        baseFare: json['baseFare']?.toDouble() ?? 0.0,
        gstAmount: json['gstAmount']?.toDouble() ?? 0.0,
        totalFare: json['totalFare']?.toDouble() ?? 0.0,
        status: json['status'] ?? 'pending',
        paymentMethod: json['paymentMethod'] ?? 'cash',
        isPaid: json['isPaid'] ?? false,
        createdAt: DateTime.parse(json['createdAt']),
        scheduledAt: json['scheduledAt'] != null
            ? DateTime.parse(json['scheduledAt'])
            : null,
        completedAt: json['completedAt'] != null
            ? DateTime.parse(json['completedAt'])
            : null,
        etaMinutes: json['etaMinutes'] ?? 30,
        goodsDescription: json['goodsDescription'],
        rating: json['rating']?.toDouble(),
        reviewComment: json['reviewComment'],
      );
}
