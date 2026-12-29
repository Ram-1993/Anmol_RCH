import 'package:drift/drift.dart';

class Dtype extends Table {
  TextColumn get dtypeEn => text().nullable()();   // dtype_en
  IntColumn get code => integer().nullable()();    // code
  TextColumn get dtypeHi => text().nullable()();   // dtype_hi
  TextColumn get dtypeKn => text().nullable()();   // dtype_kn
  TextColumn get dtypeTe => text().nullable()();   // dtype_te
}
