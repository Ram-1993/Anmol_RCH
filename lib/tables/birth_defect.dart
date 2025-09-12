import 'package:drift/drift.dart';

class BirthDefect extends Table {
  IntColumn get id => integer().autoIncrement()(); // Primary key, auto-increment
  TextColumn get nameEn => text().nullable()();    // English name
  TextColumn get nameHi => text().nullable()();    // Hindi name
  TextColumn get nameKn => text().nullable()();    // Kannada name
  TextColumn get nameTe => text().nullable()();    // Telugu name
}
