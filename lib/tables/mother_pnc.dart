import 'package:drift/drift.dart';

class MotherPnc extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ashaId => integer().named('asha_id').nullable()();
  IntColumn get mobileId => integer().named('mobile_id').nullable()();
  TextColumn get villageId => text().named('village_id').nullable()();
  TextColumn get anmId => text().named('anm_id').nullable()();
  IntColumn get rchId => integer().named('rch_id').nullable()();
  TextColumn get pncPeriod => text().named('pnc_period').nullable()();
  IntColumn get pncVisit => integer().named('pnc_visit').nullable()();
  TextColumn get pncDate => text().named('pnc_date').nullable()();
  IntColumn get ifa => integer().nullable()();
  TextColumn get ppc => text().nullable()();
  TextColumn get ppcOther => text().named('ppc_other').nullable()();
  TextColumn get dangerSign => text().named('danger_sign').nullable()();
  TextColumn get otherDangerSign => text().named('other_danger_sign').nullable()();
  TextColumn get referralFacility => text().named('refferal_facility').nullable()();
  TextColumn get placeName => text().named('place_name').nullable()();
  TextColumn get motherDeath => text().named('mother_death').nullable()();
  TextColumn get dateOfDeath => text().named('date_of_death').nullable()();
  TextColumn get probableCause => text().named('probable_cause').nullable()();
  TextColumn get otherCause => text().named('other_cause').nullable()();
  TextColumn get placeOfDeath => text().named('place_of_death').nullable()();
  TextColumn get remarks => text().named('remaks').nullable()();
  TextColumn get pncEx1 => text().named('pnc_ex1').nullable()();
  TextColumn get pncEx2 => text().named('pnc_ex2').nullable()();
}
