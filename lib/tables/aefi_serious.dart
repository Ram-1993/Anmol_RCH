import 'package:drift/drift.dart';

class AefiSerious extends Table {
  IntColumn get id => integer()();                 // id INTEGER
  TextColumn get valueEn => text().nullable()();   // value_en TEXT
  TextColumn get valueHi => text().nullable()();   // value_hi TEXT
  TextColumn get valueKn => text().nullable()();   // value_kn TEXT
  TextColumn get valueTe => text().nullable()();   // value_te TEXT

  @override
  Set<Column> get primaryKey => {id};             // Primary key on 'id'
}
