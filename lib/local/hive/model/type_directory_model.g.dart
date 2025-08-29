// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_directory_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TypeDirectoryModelAdapter extends TypeAdapter<TypeDirectoryModel> {
  @override
  final int typeId = 2;

  @override
  TypeDirectoryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TypeDirectoryModel(
      typeDirectory: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TypeDirectoryModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.typeDirectory);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypeDirectoryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
