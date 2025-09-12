import 'package:drift/drift.dart';

class PregnantWoman extends Table {
  IntColumn get id => integer().autoIncrement().named('_id')();

  IntColumn get mobileId => integer().named('mobile_id').nullable()();

  IntColumn get ashaId => integer().named('asha_id').nullable()();

  IntColumn get ecNo => integer().named('ec_no').nullable()();

  IntColumn get rchId => integer().named('rch_id').nullable()();

  TextColumn get regDate => text().named('reg_date').nullable()();

  TextColumn get srNo => text().named('Srno').nullable()();

  TextColumn get name => text().named('name').nullable()();

  IntColumn get age => integer().named('age').nullable()();

  TextColumn get dob => text().named('dob').nullable()();

  TextColumn get address => text().named('address').nullable()();

  TextColumn get hname => text().named('hname').nullable()();

  IntColumn get hage => integer().named('hage').nullable()();

  TextColumn get religion => text().named('religion').nullable()();

  TextColumn get bpl => text().named('bpl').nullable()();

  TextColumn get caste => text().named('caste').nullable()();

  TextColumn get whoseMobile => text().named('whose_mobile').nullable()();

  TextColumn get mobile => text().named('mobile').nullable()();

  IntColumn get aadharNo => integer().named('aadhar_no').nullable()();

  TextColumn get bankName => text().named('bank_name').nullable()();

  TextColumn get branchName => text().named('branch_name').nullable()();

  TextColumn get accountNo => text().named('account_no').nullable()();

  TextColumn get ifscCode => text().named('ifsc_code').nullable()();

  TextColumn get lmpDate => text().named('lmp_date').nullable()();

  TextColumn get reg12Weeks => text().named('reg_12weeks').nullable()();

  IntColumn get weekReg => integer().named('week_reg').nullable()();

  TextColumn get eddDate => text().named('edd_date').nullable()();

  TextColumn get pastIllness => text().named('past_illness').nullable()();

  TextColumn get otherPast => text().named('other_past').nullable()();

  TextColumn get bloodGroup => text().named('blood_group').nullable()();

  IntColumn get totalPreg =>
      integer().named('total_preg').withDefault(const Constant(0))();

  TextColumn get lastPregComp => text().named('last_preg_comp').nullable()();

  TextColumn get outcomeLastPreg =>
      text().named('outcome_lastpreg').nullable()();

  TextColumn get otherLastComp => text().named('other_last_comp').nullable()();

  TextColumn get lastToLastPregComp =>
      text().named('last_to_last_preg_comp').nullable()();

  TextColumn get otherCompLastToLast =>
      text().named('other_comp_last_to_last').nullable()();

  TextColumn get outcomeLastToLast =>
      text().named('outcome_last_to_last').nullable()();

  TextColumn get expectedFacility =>
      text().named('expected_facility').nullable()();

  TextColumn get placeName => text().named('place_name').nullable()();

  TextColumn get vdrlTestDate => text().named('vdrl_test_date').nullable()();

  TextColumn get vdrlTestResult =>
      text().named('vdrl_test_result').nullable()();

  TextColumn get hivTestDate => text().named('hiv_test_date').nullable()();

  TextColumn get hivTestResult => text().named('hiv_test_result').nullable()();

  RealColumn get weight => real().named('weight').nullable()();

  RealColumn get height => real().named('height').nullable()();

  RealColumn get bmi => real().named('bmi').nullable()();

  IntColumn get anmId => integer().named('anm_id').nullable()();

  TextColumn get villageId => text().named('village_id').nullable()();

  TextColumn get pregnantEx1 => text().named('pregnant_ex1').nullable()();

  TextColumn get pregnantEx2 => text().named('pregnant_ex2').nullable()();

  TextColumn get deletedFromServer =>
      text().named('Deleted_From_Server').withDefault(const Constant('0'))();

  TextColumn get qrCode => text().named('qr_code').nullable()();

  TextColumn get entryType => text().named('Entry_Type').nullable()();

  TextColumn get pvtgTagging => text().named('pvtg_tagging').nullable()();
}
