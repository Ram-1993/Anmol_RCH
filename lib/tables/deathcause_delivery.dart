import 'package:drift/drift.dart';

class DeathCauseDelivery extends Table {
  IntColumn get id => integer().nullable()();      // id
  TextColumn get causeEn => text().nullable()();   // cause_en
  TextColumn get causeHi => text().nullable()();   // cause_hi
  TextColumn get causeKn => text().nullable()();   // cause_kn
  TextColumn get causeTe => text().nullable()();   // cause_te
}
