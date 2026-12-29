import 'package:drift/drift.dart';

class HealthSubFacility extends Table {

  @override
  String get tableName => "healthsubfaclility";

  IntColumn get sid => integer()();
  TextColumn get nameE => text().named('name_e').nullable()();
  TextColumn get nameG => text().named('name_g').nullable()();
  TextColumn get pid => text().nullable()();
  TextColumn get tCode => text().named('t_code').nullable()();
  TextColumn get dCode => text().named('d_code').nullable()();
  TextColumn get code16 => text().named('code_16').nullable()();
  TextColumn get phyVcode => text().named('phy_vcode').nullable()();
  TextColumn get isTrible => text().named('is_trible').nullable()();
  TextColumn get isNotional => text().named('is_notional').nullable()();
  TextColumn get subfacilityEx1 => text().named('subfacility_ex1').nullable()();
  TextColumn get subHfrId => text().named('SUB_HFR_ID').nullable()();

  @override
  Set<Column> get primaryKey => {sid};
}
