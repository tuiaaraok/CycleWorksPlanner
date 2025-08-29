// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_task_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TypeTaskModelAdapter extends TypeAdapter<TypeTaskModel> {
  @override
  final int typeId = 3;

  @override
  TypeTaskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TypeTaskModel(
      typeTask: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TypeTaskModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.typeTask);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypeTaskModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
