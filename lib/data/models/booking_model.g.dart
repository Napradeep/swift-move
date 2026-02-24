// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BookingModelAdapter extends TypeAdapter<BookingModel> {
  @override
  final int typeId = 2;

  @override
  BookingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BookingModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      driverId: fields[2] as String?,
      vehicleType: fields[3] as String,
      pickupLat: fields[4] as double,
      pickupLng: fields[5] as double,
      pickupAddress: fields[6] as String,
      dropLat: fields[7] as double,
      dropLng: fields[8] as double,
      dropAddress: fields[9] as String,
      distanceKm: fields[10] as double,
      baseFare: fields[11] as double,
      gstAmount: fields[12] as double,
      totalFare: fields[13] as double,
      status: fields[14] as String,
      paymentMethod: fields[15] as String,
      isPaid: fields[16] as bool,
      createdAt: fields[17] as DateTime,
      scheduledAt: fields[18] as DateTime?,
      completedAt: fields[19] as DateTime?,
      etaMinutes: fields[20] as int,
      goodsDescription: fields[21] as String?,
      rating: fields[22] as double?,
      reviewComment: fields[23] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, BookingModel obj) {
    writer
      ..writeByte(24)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.driverId)
      ..writeByte(3)
      ..write(obj.vehicleType)
      ..writeByte(4)
      ..write(obj.pickupLat)
      ..writeByte(5)
      ..write(obj.pickupLng)
      ..writeByte(6)
      ..write(obj.pickupAddress)
      ..writeByte(7)
      ..write(obj.dropLat)
      ..writeByte(8)
      ..write(obj.dropLng)
      ..writeByte(9)
      ..write(obj.dropAddress)
      ..writeByte(10)
      ..write(obj.distanceKm)
      ..writeByte(11)
      ..write(obj.baseFare)
      ..writeByte(12)
      ..write(obj.gstAmount)
      ..writeByte(13)
      ..write(obj.totalFare)
      ..writeByte(14)
      ..write(obj.status)
      ..writeByte(15)
      ..write(obj.paymentMethod)
      ..writeByte(16)
      ..write(obj.isPaid)
      ..writeByte(17)
      ..write(obj.createdAt)
      ..writeByte(18)
      ..write(obj.scheduledAt)
      ..writeByte(19)
      ..write(obj.completedAt)
      ..writeByte(20)
      ..write(obj.etaMinutes)
      ..writeByte(21)
      ..write(obj.goodsDescription)
      ..writeByte(22)
      ..write(obj.rating)
      ..writeByte(23)
      ..write(obj.reviewComment);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
