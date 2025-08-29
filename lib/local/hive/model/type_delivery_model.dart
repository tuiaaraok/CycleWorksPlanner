import 'package:hive_flutter/hive_flutter.dart';
part 'type_delivery_model.g.dart';

@HiveType(typeId: 1)
class TypeDeliveryModel {
  @HiveField(0)
  String typeDelivery;
  TypeDeliveryModel({required this.typeDelivery});
}
