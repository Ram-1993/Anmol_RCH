import 'package:drift/drift.dart';

class Villages extends Table {
  TextColumn get distCd => text().named('DIST_CD')();
  TextColumn get talCd => text().named('TAL_CD')();
  TextColumn get phcCd => text().named('PHC_CD')();
  TextColumn get subPhcCd => text().named('SUBPHC_CD')();
  TextColumn get villageCd => text().named('VILLAGE_CD')();
  TextColumn get nameE => text().named('name_e')();
  TextColumn get villages1 => text().named('villages1')();
  TextColumn get stateCode => text().named('StateCode')();
  TextColumn get healthFacilityType => text().named('HealthFacilityType')();

  @override
  Set<Column> get primaryKey => {villageCd}; // optional (choose a PK)
}
