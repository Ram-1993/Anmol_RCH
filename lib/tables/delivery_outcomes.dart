import 'package:drift/drift.dart';

class DeliveryOutcomes extends Table {
  TextColumn get outcomeEn => text().nullable()();   // outcome_en
  IntColumn get code => integer().nullable()();      // code
  TextColumn get outcomeHi => text().nullable()();   // outcome_hi
  TextColumn get outcomeKn => text().nullable()();   // outcome_kn
  TextColumn get outcomeTe => text().nullable()();   // outcome_te
}
