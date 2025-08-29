// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_delivery_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TypeDeliveryModelAdapter extends TypeAdapter<TypeDeliveryModel> {
  @override
  final int typeId = 1;

  @override
  TypeDeliveryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TypeDeliveryModel(
      typeDelivery: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TypeDeliveryModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.typeDelivery);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypeDeliveryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
