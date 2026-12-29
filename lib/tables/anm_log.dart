import 'package:drift/drift.dart';

class AnmLog extends Table {
  IntColumn get id => integer().autoIncrement()(); // Primary key, AUTOINCREMENT
  TextColumn get loginDate => text().nullable()(); // varchar
  IntColumn get internetStatus => integer().nullable()();
  IntColumn get pendingRecords => integer().nullable()();
  TextColumn get logoutDate => text().nullable()(); // varchar
  IntColumn get recordEntered => integer().nullable()();
  IntColumn get recordSync => integer().nullable()();
  IntColumn get sent => integer().nullable()();
  IntColumn get anmId => integer().nullable()();
  IntColumn get previousRecord => integer().nullable()();
  TextColumn get anmLogEx1 => text().nullable()();
  TextColumn get anmLogEx2 => text().nullable()();
}
