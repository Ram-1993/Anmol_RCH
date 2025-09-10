import 'package:drift/drift.dart';

class HealthFacilities extends Table {

  @override
  String get tableName => "health_facllity";

  IntColumn get pid => integer()(); // INTEGER (Primary ID — you can mark as primaryKey if needed)
  TextColumn get nameE => text().nullable()(); // TEXT
  TextColumn get nameG => text().nullable()(); // TEXT
  TextColumn get cid => text().nullable()();
  TextColumn get dcode => text().nullable()();
  TextColumn get tcode => text().nullable()();
  TextColumn get bid => text().nullable()();
  TextColumn get code16 => text().nullable()(); // "code_16"
  TextColumn get phyVcode => text().nullable()(); // "phy_vcode"
  TextColumn get facilityType => text().nullable()(); // "facility_type"
  TextColumn get isTrible => text().nullable()(); // "is_trible"
  TextColumn get isNotional => text().nullable()(); // "is_notional"
  TextColumn get facilityEx1 => text().nullable()(); // "facility_ex1"
  TextColumn get hfrId => text().nullable()(); // "HFR_ID"

  @override
  Set<Column> get primaryKey => {pid}; // If pid is your primary key
}
