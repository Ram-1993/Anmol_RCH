import 'package:drift/drift.dart';

class AshaDets extends Table {
  IntColumn get aid => integer()(); // Primary key
  TextColumn get anmName => text().withLength(min: 1, max: 50)(); // ANM Name
  TextColumn get ashaName => text().withLength(min: 1, max: 50)(); // ASHA Name
  TextColumn get aganwadi => text().nullable()(); // Anganwadi
  TextColumn get phc => text().nullable()(); // PHC
  TextColumn get chc => text().nullable()(); // CHC
  TextColumn get block => text().nullable()(); // Block
  TextColumn get distt => text().nullable()(); // District
  TextColumn get village => text().nullable()(); // Village
  IntColumn get mobileAnm => integer().nullable()(); // ANM Mobile

  @override
  Set<Column> get primaryKey => {aid}; // Primary key
}
