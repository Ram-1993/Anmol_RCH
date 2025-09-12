import 'package:drift/drift.dart';

class NdhmServiceDescription extends Table {
  IntColumn get id => integer().autoIncrement()(); // PRIMARY KEY AUTOINCREMENT
  IntColumn get webServiceId => integer().nullable()();
  TextColumn get webServiceUrl => text().nullable()();
  TextColumn get webServiceType => text().nullable()();
}
