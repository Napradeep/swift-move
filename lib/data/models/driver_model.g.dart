// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DriverModelAdapter extends TypeAdapter<DriverModel> {
  @override
  final int typeId = 1;

  @override
  DriverModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DriverModel(
      id: fields[0] as String,
      name: fields[1] as String,
      phone: fields[2] as String,
      avatar: fields[3] as String?,
      vehicleType: fields[4] as String,
      vehicleNumber: fields[5] as String,
      isOnline: fields[6] as bool,
      rating: fields[7] as double,
      totalTrips: fields[8] as int,
      currentLat: fields[9] as double,
      currentLng: fields[10] as double,
      createdAt: fields[11] as DateTime,
      licenseNumber: fields[12] as String?,
      vehicleModel: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, DriverModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.avatar)
      ..writeByte(4)
      ..write(obj.vehicleType)
      ..writeByte(5)
      ..write(obj.vehicleNumber)
      ..writeByte(6)
      ..write(obj.isOnline)
      ..writeByte(7)
      ..write(obj.rating)
      ..writeByte(8)
      ..write(obj.totalTrips)
      ..writeByte(9)
      ..write(obj.currentLat)
      ..writeByte(10)
      ..write(obj.currentLng)
      ..writeByte(11)
      ..write(obj.createdAt)
      ..writeByte(12)
      ..write(obj.licenseNumber)
      ..writeByte(13)
      ..write(obj.vehicleModel);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DriverModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
