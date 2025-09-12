import 'package:drift/drift.dart';

class DeliveryCompl extends Table {
  IntColumn get id => integer().nullable()();        // id
  TextColumn get compEn => text().nullable()();      // comp_en
  TextColumn get compHi => text().nullable()();      // comp_hi
  TextColumn get compKn => text().nullable()();      // comp_kn
  TextColumn get compTe => text().nullable()();      // comp_te
}
