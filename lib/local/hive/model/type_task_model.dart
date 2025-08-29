import 'package:hive_flutter/hive_flutter.dart';
part 'type_task_model.g.dart';

@HiveType(typeId: 3)
class TypeTaskModel {
  @HiveField(0)
  String typeTask;
  TypeTaskModel({required this.typeTask});
}
