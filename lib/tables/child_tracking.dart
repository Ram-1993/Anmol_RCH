import 'package:drift/drift.dart';

class ChildTracking extends Table {
  IntColumn get id => integer().named('_id').autoIncrement()();

  IntColumn get ashaId => integer().named('asha_id').nullable()();
  IntColumn get villageId => integer().named('village_id').nullable()();
  IntColumn get anmId => integer().named('anm_id').nullable()();
  IntColumn get rchId => integer().named('rch_id').nullable()();
  IntColumn get crchId => integer().named('crch_id').nullable()();
  IntColumn get mobileId => integer().named('mobile_id').nullable()();

  RealColumn get weight => real().named('weight').nullable()();

  // Date columns
  TextColumn get bcg => text().named('bcg').nullable()();
  TextColumn get vitamink => text().named('vitamink').nullable()();
  TextColumn get opv0 => text().named('opv0').nullable()();
  TextColumn get opv1 => text().named('opv1').nullable()();
  TextColumn get opv2 => text().named('opv2').nullable()();
  TextColumn get opv3 => text().named('opv3').nullable()();
  TextColumn get opvb => text().named('opvb').nullable()();
  TextColumn get dpt1 => text().named('dpt1').nullable()();
  TextColumn get dpt2 => text().named('dpt2').nullable()();
  TextColumn get dpt3 => text().named('dpt3').nullable()();
  TextColumn get dptb1 => text().named('dptb1').nullable()();
  TextColumn get dptb2 => text().named('dptb2').nullable()();
  TextColumn get hepb0 => text().named('hepb0').nullable()();
  TextColumn get hepb1 => text().named('hepb1').nullable()();
  TextColumn get hepb2 => text().named('hepb2').nullable()();
  TextColumn get hepb3 => text().named('hepb3').nullable()();
  TextColumn get pentavalent1 => text().named('pentavalent1').nullable()();
  TextColumn get pentavalent2 => text().named('pentavalent2').nullable()();
  TextColumn get pentavalent3 => text().named('pentavalent3').nullable()();
  TextColumn get measeals => text().named('measeals').nullable()();
  TextColumn get measeals2 => text().named('measeals2').nullable()();
  TextColumn get jeVaccine1 => text().named('je_vaccine1').nullable()();
  TextColumn get jeVaccine2 => text().named('je_vaccine_2').nullable()();
  TextColumn get vitamina1 => text().named('vitamina1').nullable()();
  TextColumn get vitamina2 => text().named('vitamina2').nullable()();
  TextColumn get vitamina3 => text().named('vitamina3').nullable()();
  TextColumn get vitamina4 => text().named('vitamina4').nullable()();
  TextColumn get vitamina5 => text().named('vitamina5').nullable()();
  TextColumn get vitamina6 => text().named('vitamina6').nullable()();
  TextColumn get vitamina7 => text().named('vitamina7').nullable()();
  TextColumn get vitamina8 => text().named('vitamina8').nullable()();
  TextColumn get vitamina9 => text().named('vitamina9').nullable()();

  // Text fields
  TextColumn get aefi => text().named('aefi').nullable()();
  TextColumn get aefiResult => text().named('aefi_result').nullable()();
  TextColumn get nonSeriousReason => text().named('non_serious_reason').nullable()();
  TextColumn get seriousReason => text().named('serious_reason').nullable()();
  TextColumn get vaccineName => text().named('vaccine_name').nullable()();
  TextColumn get vaccineBatch => text().named('vaccine_batch').nullable()();
  TextColumn get vaccineExpDate => text().named('vaccine_exp_date').nullable()();
  TextColumn get vaccineManu => text().named('vaccine_manu').nullable()();
  TextColumn get caseClouser => text().named('case_clouser').nullable()();
  TextColumn get clouserReason => text().named('clouser_reason').nullable()();
  TextColumn get deathOfDeath => text().named('death_of_death').nullable()();
  TextColumn get probableCause => text().named('probable_cause').nullable()();
  TextColumn get otherDeathCause => text().named('other_death_cause').nullable()();
  TextColumn get placeOfDeath => text().named('place_of_death').nullable()();
  TextColumn get otherReason => text().named('other_reason').nullable()();
  IntColumn get infantNo => integer().named('infant_no').nullable()();
  TextColumn get remarks => text().named('remarks').nullable()();
  IntColumn get immuCode => integer().named('immu_code').nullable()();
  TextColumn get immuDate => text().named('immu_date').nullable()();
  TextColumn get childTrackingEx1 => text().named('child_tracking_ex1').nullable()();
  TextColumn get childTrackingEx2 => text().named('child_tracking_ex2').nullable()();
  TextColumn get fullyImmunized => text().named('Fully_Immunized').nullable()();
}
