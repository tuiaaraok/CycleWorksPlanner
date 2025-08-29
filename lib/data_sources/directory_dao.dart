import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:drift/drift.dart';

class DirectoryDao extends DatabaseAccessor<AppDatabase> {
  DirectoryDao(super.db);
  Future<int> insertDirectory(DirectoryCompanion data) async {
    return await into(db.directory).insert(data);
  }

  Future<int> updateDirectory(DirectoryData data) async {
    return await (db.update(db.directory)
      ..where((tbl) => tbl.id.equals(data.id))).write(data);
  }

  Future<void> deleteDirectory(DirectoryData data) async {
    await (db.delete(db.directory)
      ..where((tbl) => tbl.id.equals(data.id))).go();
  }

  Future<DirectoryData?> getDirectory(int id) async {
    return await (db.select(db.directory)
      ..where((tbl) => tbl.id.equals(id))).getSingle();
  }

  Stream<List<DirectoryData>> getDirectoryList() {
    return db.select(db.directory).watch();
  }
}
