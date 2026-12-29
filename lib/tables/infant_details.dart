import 'package:drift/drift.dart';

class InfantDetails extends Table {
  IntColumn get id =>
      integer().autoIncrement().named('_id')(); // Primary key AUTOINCREMENT
  TextColumn get ashaId => text().named('asha_id').nullable()();

  IntColumn get mobileId => integer().named('mobile_id').nullable()();

  IntColumn get rchId => integer().named('rch_id').nullable()();

  IntColumn get crchId => integer().named('crch_id').nullable()();

  TextColumn get villageId => text().named('village_id').nullable()();

  TextColumn get anmId => text().named('anm_id').nullable()();

  TextColumn get infantTerm => text().named('infant_term').nullable()();

  IntColumn get corticosteroid => integer().nullable()();

  TextColumn get sex => text().nullable()();

  TextColumn get babyCried => text().named('baby_cried').nullable()();

  TextColumn get resuscitation => text().nullable()();

  TextColumn get higherFacility => text().named('higher_facility').nullable()();

  TextColumn get birthDefect => text().named('birth_defect').nullable()();

  TextColumn get otherBirthDefect =>
      text().named('other_birth_defect').nullable()();

  TextColumn get weight => text().named('weight').nullable()(); // REAL(1,1)
  TextColumn get breastFeeding => text().named('breast_feeding').nullable()();

  TextColumn get opv0 => text().nullable()();

  TextColumn get bcg => text().nullable()();

  TextColumn get hepb0 => text().nullable()();

  TextColumn get vitk => text().nullable()();

  TextColumn get name => text().nullable()();

  IntColumn get infantNo => integer().named('infant_no').nullable()();

  TextColumn get infantEx1 => text().named('infant_ex1').nullable()();

  TextColumn get infantEx2 => text().named('infant_ex2').nullable()();

  TextColumn get infantEx3 => text().named('infant_ex3').nullable()();

  TextColumn get hbig => text().named('HBIG').nullable()();
}
