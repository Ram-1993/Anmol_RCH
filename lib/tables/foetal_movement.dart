import 'package:drift/drift.dart';

class FoetalMovement extends Table {
  IntColumn get id => integer()();            // id column
  TextColumn get typeEn => text().nullable()();  // type_en
  TextColumn get typeHi => text().nullable()();  // type_hi
  TextColumn get typeKn => text().nullable()();  // type_kn
  TextColumn get typeTe => text().nullable()();  // type_te

  @override
  Set<Column> get primaryKey => {id};
}
