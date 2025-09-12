import 'package:drift/drift.dart';

class InfantPnc extends Table {
  IntColumn get id => integer().autoIncrement().named('_id')(); // Primary key AUTOINCREMENT
  IntColumn get ashaId => integer().named('asha_id').nullable()();
  TextColumn get villageId => text().named('village_id').nullable()();
  TextColumn get anmId => text().named('anm_id').nullable()();
  IntColumn get rchId => integer().named('rch_id').nullable()();
  IntColumn get crchId => integer().named('crch_id').nullable()();
  IntColumn get mobileId => integer().named('mobile_id').nullable()();
  TextColumn get pncPeriod => text().named('pnc_period').nullable()();
  IntColumn get pncVisit => integer().named('pnc_visit').nullable()();
  TextColumn get pncDate => text().named('pnc_date').nullable()();
  TextColumn get weightInfant => text().named('weight_infant').nullable()(); // REAL(1,1)
  TextColumn get dangerSign => text().named('danger_sign').nullable()();
  TextColumn get otherDangerSign => text().named('other_danger_sign').nullable()();
  TextColumn get referralFacility => text().named('referral_facility').nullable()();
  TextColumn get placeName => text().named('place_name').nullable()();
  TextColumn get infantDeath => text().named('infant_death').nullable()();
  TextColumn get dateOfDeath => text().named('date_of_death').nullable()();
  TextColumn get probableCause => text().named('probable_cause').nullable()();
  TextColumn get otherReason => text().named('other_reason').nullable()();
  TextColumn get placeDeath => text().named('place_death').nullable()();
  TextColumn get remarks => text().nullable()();
  IntColumn get infantNo => integer().named('infant_no').nullable()();
  TextColumn get infantPncEx1 => text().named('infant_pnc_ex1').nullable()();
  TextColumn get infantPncEx2 => text().named('infant_pnc_ex2').nullable()();
}
