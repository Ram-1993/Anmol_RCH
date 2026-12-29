import 'package:drift/drift.dart';

class DeliveryConductBy extends Table {
  IntColumn get id => integer().nullable()();          // id
  TextColumn get nameEn => text().nullable()();        // name_en
  TextColumn get nameHi => text().nullable()();        // name_hi
  TextColumn get nameKn => text().nullable()();        // name_kn
  TextColumn get nameTe => text().nullable()();        // name_te
}
