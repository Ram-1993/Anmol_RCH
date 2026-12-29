import 'package:drift/drift.dart';

class Ecs extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get ecNo => integer().named('ec_no').nullable()();
  IntColumn get mctsId => integer().named('mcts_id').nullable()();
  TextColumn get distt => text().nullable()();
  TextColumn get block => text().nullable()();
  TextColumn get phc => text().nullable()();
  TextColumn get subcenter => text().nullable()();
  TextColumn get village => text().nullable()();

  TextColumn get surveyDate => text().named('survey_date').nullable()();

  IntColumn get familyNo => integer().named('family_no').nullable()();
  TextColumn get name => text().nullable()();
  IntColumn get age => integer().nullable()();
  TextColumn get education => text().nullable()();
  TextColumn get hname => text().nullable()();
  IntColumn get hage => integer().named('hage').withDefault(const Constant(0))();
  TextColumn get heducation => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get mobile => text().nullable()();
  TextColumn get caste => text().nullable()();
  TextColumn get religion => text().nullable()();
  IntColumn get marriageYear => integer().named('marriage_year').nullable()();

  TextColumn get bpl => text().withLength(min: 0, max: 2).nullable()();

  IntColumn get aliveSon => integer().named('alive_son').nullable()();
  IntColumn get aliveDaughter => integer().named('alive_daughter').nullable()();
  IntColumn get ychildYear => integer().named('ychild_year').nullable()();
  IntColumn get ychildMonth => integer().named('ychild_month').nullable()();

  TextColumn get lyearDelivery =>
      text().named('lyear_delivery').withLength(min: 0, max: 1).nullable()();

  TextColumn get ddate => text().named('ddate').nullable()();
  TextColumn get dplace => text().nullable()();
  TextColumn get dman => text().nullable()();
  TextColumn get ancCheckup => text().named('anc_checkup').nullable()();
  TextColumn get jssy => text().nullable()();
  TextColumn get dresult => text().nullable()();

  TextColumn get lyearDeath =>
      text().named('lyear_death').withLength(min: 0, max: 1).nullable()();

  IntColumn get deathYear => integer().named('death_year').nullable()();
  IntColumn get deathMonth => integer().named('death_month').nullable()();
  IntColumn get deathDay => integer().named('death_day').nullable()();

  TextColumn get csex =>
      text().named('csex').withLength(min: 0, max: 1).nullable()();

  TextColumn get pregnant =>
      text().named('pregnant').withLength(min: 0, max: 1).nullable()();

  TextColumn get child => text().nullable()();
  TextColumn get when_ => text().named('when_').nullable()();
  TextColumn get familyPlanning =>
      text().named('family_planning').nullable()();
  TextColumn get resources => text().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get futurePlanning =>
      text().named('future_planning').nullable()();

  TextColumn get lmp => text().nullable()();

  IntColumn get adhar => integer().nullable()();
  IntColumn get hadhar => integer().nullable()();
  IntColumn get bamashah => integer().nullable()();
  IntColumn get rchId => integer().named('rch_id').nullable()();
  IntColumn get mobileId => integer().named('mobile_id').nullable()();
  IntColumn get ashaId => integer().named('asha_id').nullable()();
  IntColumn get visitNo => integer().named('visit_no').nullable()();
  IntColumn get rchSrNo =>
      integer().named('rchSrNo').withDefault(const Constant(0))();
  IntColumn get pregRegStatus =>
      integer().named('pregRegStatus').withDefault(const Constant(0))();
  IntColumn get bankCode => integer().named('bank_code').nullable()();
  TextColumn get branchName => text().named('branch_name').nullable()();
  TextColumn get accNo => text().named('acc_no').nullable()();
  TextColumn get ifscCode => text().named('ifsc_code').nullable()();
  IntColumn get caseNo =>
      integer().named('case_no').withDefault(const Constant(1))();
  TextColumn get whoseMobile => text().named('whose_mobile').nullable()();
  IntColumn get ageAtMarriage =>
      integer().named('age_at_marriage').withDefault(const Constant(0))();
  TextColumn get hbankName => text().named('hbank_name').nullable()();
  IntColumn get hbankAcc =>
      integer().named('hbank_acc').withDefault(const Constant(0))();
  TextColumn get hbankBranch => text().named('hbank_branch').nullable()();
  IntColumn get childrenBornMale =>
      integer().named('children_born_male').withDefault(const Constant(0))();
  IntColumn get childrenBornFemale =>
      integer().named('childern_born_female').withDefault(const Constant(0))();
  TextColumn get ecInfertile => text().named('ec_infertile').nullable()();
  TextColumn get infertileRefer =>
      text().named('infertile_refer').nullable()();
  TextColumn get financialYear =>
      text().named('financial_year').nullable()();
  TextColumn get exText1 => text().named('ex_text1').nullable()();
  TextColumn get exText2 => text().named('ex_text2').nullable()();
  TextColumn get exText3 => text().named('ex_text3').nullable()();
  TextColumn get exText4 => text().named('ex_text4').nullable()();
  TextColumn get exText5 => text().named('ex_text5').nullable()();

  TextColumn get healthSubFacilityCode =>
      text().named('HealthSubFacility_Code').nullable()();
  IntColumn get talukaCode => integer().named('Taluka_Code').nullable()();

  TextColumn get deletedFromServer => text().named('Deleted_From_Server').withDefault(const Constant('0'))();

  TextColumn get entryType => text().named('Entry_Type').nullable()();
  TextColumn get pMob => text().named('P_Mob').nullable()();
  TextColumn get pAdd => text().named('P_Add').nullable()();
  TextColumn get pDob => text().named('P_Dob').nullable()();

  TextColumn get wifeDob => text().named('Wife_DOB').nullable()();
  TextColumn get hbsAgTest => text().named('HBsAg_Test').nullable()();
  TextColumn get hbsAgDate => text().named('HBsAg_Date').nullable()();
  TextColumn get hbsAgResult => text().named('HBsAg_Result').nullable()();
  TextColumn get pvtgTagging => text().named('pvtg_tagging').nullable()();
}

