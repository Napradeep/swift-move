class VehicleModel {
  final String id;
  final String name;
  final String subtitle;
  final String capacity;
  final String iconPath;
  final double farePerKm;
  final double baseFare;
  final String description;

  const VehicleModel({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.capacity,
    required this.iconPath,
    required this.farePerKm,
    required this.baseFare,
    required this.description,
  });

  static const List<VehicleModel> available = [
    VehicleModel(
      id: 'mini_truck',
      name: 'Mini Truck',
      subtitle: 'Furniture & appliances',
      capacity: 'Upto 750 kg',
      iconPath: 'assets/icons/mini_truck.png',
      farePerKm: 18.0,
      baseFare: 80.0,
      description: 'Ideal for furniture, appliances, and medium loads.',
    ),
    VehicleModel(
      id: 'medium_truck',
      name: 'Medium Truck',
      subtitle: 'House shifting (1 BHK)',
      capacity: 'Upto 1500 kg',
      iconPath: 'assets/icons/tempo.png',
      farePerKm: 25.0,
      baseFare: 150.0,
      description: 'Perfect for 1 BHK house shifting and bulk goods.',
    ),
    VehicleModel(
      id: 'large_truck',
      name: 'Large Truck',
      subtitle: 'House shifting (2-3 BHK)',
      capacity: 'Upto 3000 kg',
      iconPath: 'assets/icons/large_truck.png',
      farePerKm: 45.0,
      baseFare: 300.0,
      description:
          'Best for 2-3 BHK house shifting and heavy industrial loads.',
    ),
  ];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subtitle': subtitle,
        'capacity': capacity,
        'iconPath': iconPath,
        'farePerKm': farePerKm,
        'baseFare': baseFare,
        'description': description,
      };

  factory VehicleModel.fromJson(Map<String, dynamic> json) => VehicleModel(
        id: json['id'],
        name: json['name'],
        subtitle: json['subtitle'],
        capacity: json['capacity'],
        iconPath: json['iconPath'],
        farePerKm: json['farePerKm']?.toDouble() ?? 8.0,
        baseFare: json['baseFare']?.toDouble() ?? 30.0,
        description: json['description'] ?? '',
      );
}
