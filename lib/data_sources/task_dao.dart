import 'package:cycle_works_planner/local/tables/tables.dart';
import 'package:drift/drift.dart';

class TaskDao extends DatabaseAccessor<AppDatabase> {
  TaskDao(super.db);
  Future<int> insertTask(TaskCompanion data) async {
    return await into(db.task).insert(data);
  }

  Future<int> updateTask(TaskData data) async {
    return await (db.update(db.task)
      ..where((tbl) => tbl.id.equals(data.id))).write(data);
  }

  Future<void> deleteTask(TaskData data) async {
    await (db.delete(db.task)..where((tbl) => tbl.id.equals(data.id))).go();
  }

  Future<TaskData?> getTask(int id) async {
    return await (db.select(db.task)
      ..where((tbl) => tbl.id.equals(id))).getSingle();
  }

  Stream<List<TaskData>> getTaskList() {
    return (db.select(db.task)).watch();
  }

  Stream<List<TaskData>> getTaskListByDelivery(int idDelivery) {
    return (db.select(db.task)
      ..where((tbl) => tbl.idDelivery.equals(idDelivery))).watch();
  }
}
