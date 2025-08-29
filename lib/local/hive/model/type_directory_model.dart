import 'package:hive_flutter/hive_flutter.dart';
part 'type_directory_model.g.dart';

@HiveType(typeId: 2)
class TypeDirectoryModel {
  @HiveField(0)
  String typeDirectory;
  TypeDirectoryModel({required this.typeDirectory});
}
