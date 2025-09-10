import 'package:drift/drift.dart';

class VillageDets extends Table {
  IntColumn get id => integer().autoIncrement()();
  // Basic info - optional
  TextColumn get villageCode => text().named('village_code').nullable()();
  TextColumn get villageName => text().named('village_name').nullable()();
  TextColumn get subCenterCode => text().named('sub_center_code').nullable()();
  TextColumn get vilagePopulation => text().named('vilage_population').nullable()();
  IntColumn get eligibleCouple => integer().named('eligible_couple').nullable()();
  IntColumn get estimatedPw => integer().named('estimated_pw').nullable()();
  IntColumn get estimatedInfant => integer().named('estimated_infant').nullable()();
  // Contacts
  TextColumn get pchLandline => text().named('pch_landline').nullable()();
  TextColumn get phcMob => text().named('phc_mob').nullable()();
  TextColumn get fruName => text().named('fru_name').nullable()();
  TextColumn get fruLandline => text().named('fru_landline').nullable()();
  TextColumn get fruMob => text().named('fru_mob').nullable()();
  TextColumn get transportMob => text().named('transport_mob').nullable()();
  TextColumn get transportLandline => text().named('transport_landline').nullable()();
  // Created/Updated
  TextColumn get createdBy => text().named('created_by').nullable()();
  TextColumn get createdOn => text().named('created_on').nullable()();
  TextColumn get updatedBy => text().named('updated_by').nullable()();
  TextColumn get updatedOn => text().named('updated_on').nullable()();
  // PHC/FRU info
  TextColumn get phcName => text().named('phc_name').nullable()();
  TextColumn get phcAddress => text().named('phc_address').nullable()();
  TextColumn get fruAddress => text().named('fru_address').nullable()();
  // Staff counts
  IntColumn get anmcount => integer().named('anmcount').nullable()();
  IntColumn get ashacount => integer().named('ashacount').nullable()();
  IntColumn get awwcount => integer().named('awwcount').nullable()();
  IntColumn get mpwcount => integer().named('mpwcount').nullable()();
  // Additional info
  TextColumn get add1 => text().named('add1').nullable()();
  TextColumn get add2 => text().named('add2').nullable()();
  TextColumn get villageEx1 => text().named('village_ex1').nullable()();
  // Counters with default 0
  IntColumn get ecCount => integer().named('ec_count').withDefault(const Constant(0))();
  IntColumn get ecTrackingCount => integer().named('ec_tracking_count').withDefault(const Constant(0))();
  IntColumn get pwCount => integer().named('pw_count').withDefault(const Constant(0))();
  IntColumn get pwMedicalCount => integer().named('pw_medical_count').withDefault(const Constant(0))();
  IntColumn get ancCount => integer().named('anc_count').withDefault(const Constant(0))();
  IntColumn get deliveryCount => integer().named('delivery_count').withDefault(const Constant(0))();
  IntColumn get pncCount => integer().named('pnc_count').withDefault(const Constant(0))();
  IntColumn get infantCount => integer().named('infant_count').withDefault(const Constant(0))();
  IntColumn get infantPncCount => integer().named('infant_pnc_count').withDefault(const Constant(0))();
  IntColumn get childRegistrationCount => integer().named('child_registration_count').withDefault(const Constant(0))();
  IntColumn get vaccinationCount => integer().named('vaccination_count').withDefault(const Constant(0))();
  IntColumn get childMedicalCount => integer().named('child_medical_count').withDefault(const Constant(0))();
  // Download status counters with default 0
  IntColumn get ecCountDownloadStatus => integer().named('ec_count_download_status').withDefault(const Constant(0))();
  IntColumn get ecTrackingCountDownloadStatus => integer().named('ec_tracking_count_download_status').withDefault(const Constant(0))();
  IntColumn get pwCountDownloadStatus => integer().named('pw_count_download_status').withDefault(const Constant(0))();
  IntColumn get pwMedicalCountDownloadStatus => integer().named('pw_medical_count_download_status').withDefault(const Constant(0))();
  IntColumn get ancCountDownloadStatus => integer().named('anc_count_download_status').withDefault(const Constant(0))();
  IntColumn get deliveryCountDownloadStatus => integer().named('delivery_count_download_status').withDefault(const Constant(0))();
  IntColumn get pncCountDownloadStatus => integer().named('pnc_count_download_status').withDefault(const Constant(0))();
  IntColumn get infantCountDownloadStatus => integer().named('infant_count_download_status').withDefault(const Constant(0))();
  IntColumn get infantPncCountDownloadStatus => integer().named('infant_pnc_count_download_status').withDefault(const Constant(0))();
  IntColumn get childRegCountDownloadStatus => integer().named('child_reg_count_download_status').withDefault(const Constant(0))();
  IntColumn get vaccinationCountDownloadStatus => integer().named('vaccination_count_download_status').withDefault(const Constant(0))();
  IntColumn get childMedicalCountDownloadStatus => integer().named('child_medical_count_download_status').withDefault(const Constant(0))();
  IntColumn get fullDownloadStatus => integer().named('full_download_status').withDefault(const Constant(0))();
  // Location info - optional
  TextColumn get subCenterName => text().named('sub_center_name').nullable()();
  TextColumn get facilityName => text().named('Facility_Name').nullable()();
  TextColumn get healthFacilityCode => text().named('HealthFacilty_Code').nullable()();
  TextColumn get talukaCode => text().named('Taluka_Code').nullable()();
  TextColumn get talukaName => text().named('Taluka_Name').nullable()();
  TextColumn get blockCode => text().named('BLOCK_CODE').nullable()();
  TextColumn get blockName => text().named('Block_NAME').nullable()();
  TextColumn get districtCode => text().named('DISTRICT_CODE').nullable()();
  TextColumn get districtName => text().named('DISTRICT_NAME').nullable()();
  IntColumn get abhaCountDownloadStatus => integer().named('abha_count_download_status').withDefault(const Constant(0))();
  TextColumn get stateCode => text().named('StateCode').nullable()();
  TextColumn get healthFacilityType => text().named('HealthFacilityType').nullable()();
}
