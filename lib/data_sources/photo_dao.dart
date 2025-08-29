import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:drift/drift.dart';

class PhotoDao extends DatabaseAccessor<AppDatabase> {
  PhotoDao(super.db);
  Future<int> insertPhoto(PhotoCompanion data) async {
    return await into(db.photo).insert(data);
  }

  Future<int> updatePhoto(PhotoData data) async {
    return await (db.update(db.photo)
      ..where((tbl) => tbl.id.equals(data.id))).write(data);
  }

  Future<void> deletePhoto(PhotoData data) async {
    await (db.delete(db.photo)..where((tbl) => tbl.id.equals(data.id))).go();
  }

  Future<PhotoData?> getPhoto(int id) async {
    return await (db.select(db.photo)
      ..where((tbl) => tbl.id.equals(id))).getSingle();
  }

  Stream<List<PhotoData>> getPhotoDeliverylList(int idDelivery) {
    return (db.select(db.photo)
      ..where((tbl) => tbl.idDelivery.equals(idDelivery))).watch();
  }
}
