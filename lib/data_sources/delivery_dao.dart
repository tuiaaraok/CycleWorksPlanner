import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:drift/drift.dart';

class DeliveryDao extends DatabaseAccessor<AppDatabase> {
  DeliveryDao(super.db);
  Future<int> insertDelivery(DeliveryCompanion data) async {
    return await into(db.delivery).insert(data);
  }

  Future<int> updateDelivery(DeliveryData data) async {
    return await (db.update(db.delivery)
      ..where((tbl) => tbl.id.equals(data.id))).write(data);
  }

  Future<void> deleteDelivery(DeliveryData data) async {
    await (db.delete(db.delivery)..where((tbl) => tbl.id.equals(data.id))).go();
  }

  Future<DeliveryData?> getDelivery(int id) async {
    return await (db.select(db.delivery)
      ..where((tbl) => tbl.id.equals(id))).getSingle();
  }

  Stream<List<DeliveryData>> watchDeliveryList() {
    return db.select(db.delivery).watch();
  }

  Future<List<DeliveryData>> getDeliveryList() {
    return db.select(db.delivery).get();
  }
}
