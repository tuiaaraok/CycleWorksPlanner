import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
part 'tables.g.dart';

class Delivery extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get parcelType => text()();
  TextColumn get urgency => text()();
  TextColumn get recipient => text()();
  TextColumn get address => text()();
  DateTimeColumn get date => dateTime().withDefault(Constant(DateTime.now()))();
  TextColumn get notes => text()();
}

class Directory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get description => text()();
}

class Photo extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get idDelivery => integer().references(Delivery, #id)();
  DateTimeColumn get date => dateTime().withDefault(Constant(DateTime.now()))();
  TextColumn get description => text()();
  BlobColumn get photo => blob()();
}

class Task extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get idDelivery => integer().references(Delivery, #id)();
  TextColumn get type => text()();
  DateTimeColumn get date => dateTime().withDefault(Constant(DateTime.now()))();
  TextColumn get description => text()();
}

@DriftDatabase(tables: [Delivery, Directory, Photo, Task])
@singleton // Помечаем как синглтон
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(path.join(dbFolder.path, 'app_database.sqlite'));
    return NativeDatabase(file);
  });
}

//dart run build_runner build
