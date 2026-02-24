import 'package:hive/hive.dart';

part 'driver_model.g.dart';

@HiveType(typeId: 1)
class DriverModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String phone;

  @HiveField(3)
  final String? avatar;

  @HiveField(4)
  final String vehicleType;

  @HiveField(5)
  final String vehicleNumber;

  @HiveField(6)
  final bool isOnline;

  @HiveField(7)
  final double rating;

  @HiveField(8)
  final int totalTrips;

  @HiveField(9)
  final double currentLat;

  @HiveField(10)
  final double currentLng;

  @HiveField(11)
  final DateTime createdAt;

  @HiveField(12)
  final String? licenseNumber;

  @HiveField(13)
  final String? vehicleModel;

  DriverModel({
    required this.id,
    required this.name,
    required this.phone,
    this.avatar,
    required this.vehicleType,
    required this.vehicleNumber,
    this.isOnline = false,
    this.rating = 5.0,
    this.totalTrips = 0,
    required this.currentLat,
    required this.currentLng,
    required this.createdAt,
    this.licenseNumber,
    this.vehicleModel,
  });

  DriverModel copyWith({
    String? name,
    String? avatar,
    bool? isOnline,
    double? rating,
    int? totalTrips,
    double? currentLat,
    double? currentLng,
  }) {
    return DriverModel(
      id: id,
      name: name ?? this.name,
      phone: phone,
      avatar: avatar ?? this.avatar,
      vehicleType: vehicleType,
      vehicleNumber: vehicleNumber,
      isOnline: isOnline ?? this.isOnline,
      rating: rating ?? this.rating,
      totalTrips: totalTrips ?? this.totalTrips,
      currentLat: currentLat ?? this.currentLat,
      currentLng: currentLng ?? this.currentLng,
      createdAt: createdAt,
      licenseNumber: licenseNumber,
      vehicleModel: vehicleModel,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'avatar': avatar,
        'vehicleType': vehicleType,
        'vehicleNumber': vehicleNumber,
        'isOnline': isOnline,
        'rating': rating,
        'totalTrips': totalTrips,
        'currentLat': currentLat,
        'currentLng': currentLng,
        'createdAt': createdAt.toIso8601String(),
        'licenseNumber': licenseNumber,
        'vehicleModel': vehicleModel,
      };

  factory DriverModel.fromJson(Map<String, dynamic> json) => DriverModel(
        id: json['id'],
        name: json['name'],
        phone: json['phone'],
        avatar: json['avatar'],
        vehicleType: json['vehicleType'],
        vehicleNumber: json['vehicleNumber'],
        isOnline: json['isOnline'] ?? false,
        rating: json['rating']?.toDouble() ?? 5.0,
        totalTrips: json['totalTrips'] ?? 0,
        currentLat: json['currentLat']?.toDouble() ?? 10.9601,
        currentLng: json['currentLng']?.toDouble() ?? 78.0766,
        createdAt: DateTime.parse(json['createdAt']),
        licenseNumber: json['licenseNumber'],
        vehicleModel: json['vehicleModel'],
      );
}
