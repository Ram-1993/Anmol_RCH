import 'package:drift/drift.dart';

class TotalCount extends Table {
  IntColumn get srNo => integer().named('sr_no')(); // PRIMARY KEY
  IntColumn get ec => integer().nullable()();
  IntColumn get ecTracking => integer().named('ec_tracking').nullable()();
  IntColumn get pregReg => integer().named('preg_reg').nullable()();
  IntColumn get motherMedical => integer().named('mother_medical').nullable()();
  IntColumn get anc => integer().nullable()();
  IntColumn get delivery => integer().nullable()();
  IntColumn get pnc => integer().nullable()();
  IntColumn get infant => integer().nullable()();
  IntColumn get infantPnc => integer().named('infant_pnc').nullable()();
  IntColumn get childTracking => integer().named('child_tracking').nullable()();

  @override
  Set<Column> get primaryKey => {srNo};
}
