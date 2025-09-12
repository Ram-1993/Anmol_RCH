import 'package:drift/drift.dart';

class NDHMAadharExists extends Table {
  IntColumn get id => integer().autoIncrement()(); // PRIMARY KEY AUTOINCREMENT
  TextColumn get stateCode => text().named('State_Code').nullable()();
  TextColumn get districtCode => text().named('District_code').nullable()();
  TextColumn get registrationNo => text().named('Registration_No').nullable()();
  TextColumn get healthIdNumber => text().named('HealthIdNumber').nullable()();
  IntColumn get aadharExisting => integer().named('Aadhar_Existing').nullable()();
  TextColumn get createdOn => text().named('Created_On').nullable()();
  TextColumn get ipAddress => text().named('IP_Address').nullable()();
  IntColumn get sourceId => integer().named('SourceID').nullable()();
  IntColumn get sent => integer().nullable()();
  TextColumn get healthBlockCode => text().named('HealthBlock_Code').nullable()();
  TextColumn get talukaCode => text().named('Taluka_Code').nullable()();
  TextColumn get healthFacilityCode => text().named('HealthFacility_Code').nullable()();
  TextColumn get healthSubFacilityCode => text().named('HealthSubFacility_Code').nullable()();
  TextColumn get villageCode => text().named('Village_Code').nullable()();
  IntColumn get aadharDemoAuth => integer().named('aadhar_demo_auth').nullable()();
}
