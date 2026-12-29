import 'package:drift/drift.dart';

class ImmuMaster extends Table {

  @override
  String get tableName => "immu_master";


  IntColumn get immuCode => integer()();
  TextColumn get immuName => text()();
  IntColumn get immuOrder => integer()();
  IntColumn get flag => integer()();

  @override
  Set<Column> get primaryKey => {immuCode};
}
