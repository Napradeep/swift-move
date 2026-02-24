import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String phone;

  @HiveField(3)
  final String? email;

  @HiveField(4)
  final String? avatar;

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  final double? homeLatitude;

  @HiveField(7)
  final double? homeLongitude;

  @HiveField(8)
  final String? homeAddress;

  @HiveField(9)
  final String? role; // 'customer' or 'driver'

  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    this.avatar,
    required this.createdAt,
    this.homeLatitude,
    this.homeLongitude,
    this.homeAddress,
    this.role,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? avatar,
    double? homeLatitude,
    double? homeLongitude,
    String? homeAddress,
    String? role,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      phone: phone,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt,
      homeLatitude: homeLatitude ?? this.homeLatitude,
      homeLongitude: homeLongitude ?? this.homeLongitude,
      homeAddress: homeAddress ?? this.homeAddress,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'avatar': avatar,
        'createdAt': createdAt.toIso8601String(),
        'homeLatitude': homeLatitude,
        'homeLongitude': homeLongitude,
        'homeAddress': homeAddress,
        'role': role,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        name: json['name'],
        phone: json['phone'],
        email: json['email'],
        avatar: json['avatar'],
        createdAt: DateTime.parse(json['createdAt']),
        homeLatitude: json['homeLatitude']?.toDouble(),
        homeLongitude: json['homeLongitude']?.toDouble(),
        homeAddress: json['homeAddress'],
        role: json['role'],
      );
}
