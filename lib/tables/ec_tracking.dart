import 'package:drift/drift.dart';


class EcTracking extends Table {

  @override
  String get tableName => "ec_tracking";

  IntColumn get id => integer().autoIncrement()();

  IntColumn get ecNo => integer().nullable()();
  IntColumn get rchId => integer().nullable()();
  IntColumn get caseNo => integer().nullable()();
  IntColumn get mobileId => integer().nullable()();

  TextColumn get visitDate => text().nullable()();

  TextColumn get pregnant => text().nullable()();
  TextColumn get pregnantTest => text().nullable()();
  TextColumn get pregResult => text().nullable()();

  TextColumn get method => text().nullable()();
  TextColumn get otherMethod => text().nullable()();

  IntColumn get visitNo => integer().withDefault(const Constant(0))();

  TextColumn get ashaId => text().nullable()();
  IntColumn get anmId => integer().nullable()();
  TextColumn get villageId => text().nullable()();

  TextColumn get trackingEx1 => text().nullable()();
  TextColumn get trackingEx2 => text().nullable()();
  TextColumn get trackingEx3 => text().nullable()();

  TextColumn get methodRecdDate => text().nullable()();

}
