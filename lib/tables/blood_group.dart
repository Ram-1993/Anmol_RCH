import 'package:drift/drift.dart';

class BloodGroup extends Table {
  IntColumn get id => integer().autoIncrement()(); // Primary key
  TextColumn get bloodGroup => text().nullable()();
  IntColumn get code => integer().nullable()();
  TextColumn get bloodGroupHi => text().nullable()();
  TextColumn get bloodGroupKn => text().nullable()();
  TextColumn get bloodGroupTe => text().nullable()();
}
