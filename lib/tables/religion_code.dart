import 'package:drift/drift.dart';

class ReligionCodes extends Table {
  TextColumn get nameEn => text().named('Name_en')();
  IntColumn get id => integer().named('id')();
  TextColumn get nameHi => text().named('Name_hi')();
  TextColumn get nameKn => text().named('Name_kn')();
  TextColumn get nameTe => text().named('Name_te')();
}
