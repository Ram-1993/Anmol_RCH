import 'package:drift/drift.dart';

class AshaDetails extends Table {
  IntColumn get villageCode => integer().nullable()(); // INTEGER in SQLite
  TextColumn get villageName => text().nullable()();
  TextColumn get ashaName => text().nullable()();
  IntColumn get ashaMob => integer().nullable()();
  IntColumn get ashaCode => integer().nullable()();
  TextColumn get ashaEx1 => text().nullable()();

  // @override
  // Set<Column> get primaryKey => {villageCode, ashaCode}; // composite primary key
}
