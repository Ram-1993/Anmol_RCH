import 'package:drift/drift.dart';

class HealthFacllity extends Table {
  IntColumn get pid => integer()(); // pid
  TextColumn get nameE => text().nullable()(); // name_e
  TextColumn get nameG => text().nullable()(); // name_g
  TextColumn get cid => text().nullable()(); // cid
  TextColumn get dcode => text().nullable()(); // dcode
  TextColumn get tcode => text().nullable()(); // tcode
  TextColumn get bid => text().nullable()(); // bid
  TextColumn get code16 => text().nullable()(); // code_16
  TextColumn get phyVcode => text().nullable()(); // phy_vcode
  TextColumn get facilityType => text().nullable()(); // facility_type
  TextColumn get isTrible => text().nullable()(); // is_trible
  TextColumn get isNotional => text().nullable()(); // is_notional
  TextColumn get facilityEx1 => text().nullable()(); // facility_ex1
  TextColumn get hfrId => text().nullable()(); // HFR_ID

  @override
  Set<Column> get primaryKey => {pid};
}
