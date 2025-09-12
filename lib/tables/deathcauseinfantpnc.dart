import 'package:drift/drift.dart';

class DeathCauseInfantPnc extends Table {
  TextColumn get causeEn => text().nullable()();   // cause_en
  IntColumn get id => integer().nullable()();      // id
  TextColumn get causeHi => text().nullable()();   // cause_hi
  TextColumn get causeKn => text().nullable()();   // cause_kn
  TextColumn get causeTe => text().nullable()();   // cause_te
}
