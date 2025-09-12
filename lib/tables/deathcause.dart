import 'package:drift/drift.dart';

class DeathCause extends Table {
  IntColumn get id => integer()(); // id
  TextColumn get causeEn => text().nullable()(); // cause_en
  TextColumn get causeHi => text().nullable()(); // cause_hi
  TextColumn get causeKn => text().nullable()(); // cause_kn
  TextColumn get causeTe => text().nullable()(); // cause_te
}
