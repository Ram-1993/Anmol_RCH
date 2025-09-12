import 'package:drift/drift.dart';

class WhoseMobileChild extends Table {
  TextColumn get nameEn => text().named('whose_mobile_name_en')();
  TextColumn get code => text().named('whose_mobile_code').nullable()();
  TextColumn get nameHi => text().named('whose_mobile_name_hi').nullable()();
  TextColumn get nameKn => text().named('whose_mobile_name_kn').nullable()();
  TextColumn get nameTe => text().named('whose_mobile_name_te').nullable()();

  @override
  Set<Column> get primaryKey => {nameEn};
}
