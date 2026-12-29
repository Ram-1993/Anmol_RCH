import 'package:drift/drift.dart';

class CompSyncStatus extends Table {
  IntColumn get id => integer().autoIncrement()(); // Primary key
  DateTimeColumn get lastSync => dateTime().nullable()(); // last_sync
  IntColumn get pendRecord => integer().nullable()(); // pend_record
  TextColumn get compEx1 => text().nullable()(); // comp_ex1
  TextColumn get compEx2 => text().nullable()(); // comp_ex2
  TextColumn get compEx3 => text().nullable()(); // comp_ex3
}
