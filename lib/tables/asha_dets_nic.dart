import 'package:drift/drift.dart';



class AshaDetsNic extends Table {
  TextColumn get stateCode => text().named('State_Code')();
  TextColumn get stateName => text().named("StateName")();
  TextColumn get districtCode => text().named("District_Code")();
  TextColumn get districtName => text().named("Dist_Name")();
  TextColumn get healthBlockCode => text().named("HealthBlock_Code")();
  TextColumn get blockName => text().named("Block_Name")();
  TextColumn get healthFacilityType => text().named("HealthFacility_Type")();
  TextColumn get healthFacilityCode => text().named("HealthFacilityCode")();
  TextColumn get phcName => text().named("Phc_Name")();
  TextColumn get healthSubFacilityCode => text().named("HealthSubFacility_Code")();
  TextColumn get subPhcName => text().named("SubPhc_Name")();
  TextColumn get villageCode => text().named("Village_Code")();
  TextColumn get villageName => text().named("Village_Name")();
  TextColumn get name => text().named("Name")();
  TextColumn get talukaCode => text().named("Taluka_code").nullable()();
  TextColumn get talukaName => text().named("Taluka_Name")();
  TextColumn get contactNo => text().named("Contact_no")();
  TextColumn get aadharNo => text().named("Aadhar_no")();
  TextColumn get ashaName => text().named("Asha_name")();
  TextColumn get ashaId => text().named("asha_id")();
  TextColumn get ruralUrban => text().named("Rural_Urban")();
  TextColumn get userName => text().named("user_name")();
  TextColumn get pwd => text().named("pwd")();
  TextColumn get asha_dets_nic_ex1 => text().named("asha_dets_nic_ex1")();
  TextColumn get asha_dets_nic_ex2 => text().named("asha_dets_nic_ex2")();
  TextColumn get districtMddsCode => text().named("District_MDDSCode")();
  TextColumn get ANM_ID => text().named("ANM_ID")();
  TextColumn get hprId => text().named("HPR_ID")();
  TextColumn get gender => text().named("Gender")();
  TextColumn get healthSubFacilityMapped => text().named("HealthSubFacilityMapped")();
  TextColumn get totalVillageMapped => text().named("TotalVillageMapped")();

}

