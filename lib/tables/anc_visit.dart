import 'package:drift/drift.dart';

class AncVisit extends Table {
  IntColumn get ashaId => integer().nullable()();
  IntColumn get id => integer().autoIncrement()(); // _id

  RealColumn get weight1 => real().withDefault(const Constant(0))(); // REAL(4,1)
  RealColumn get bp1 => real().withDefault(const Constant(0))();
  TextColumn get hb1 => text().withDefault(const Constant('0'))();
  TextColumn get urine1 => text().nullable()();
  IntColumn get ifa1 => integer().withDefault(const Constant(0))();

  RealColumn get weight2 => real().withDefault(const Constant(0))();
  RealColumn get bp2 => real().nullable()();
  TextColumn get hb2 => text().withDefault(const Constant('0'))();
  TextColumn get urine2 => text().nullable()();
  IntColumn get ifa2 => integer().withDefault(const Constant(0))();

  RealColumn get weight3 => real().withDefault(const Constant(0))();
  RealColumn get bp3 => real().nullable()();
  TextColumn get hb3 => text().withDefault(const Constant('0'))();
  TextColumn get urine3 => text().nullable()();
  IntColumn get ifa3 => integer().withDefault(const Constant(0))();

  RealColumn get weight4 => real().withDefault(const Constant(0))();
  RealColumn get bp4 => real().nullable()();
  TextColumn get hb4 => text().withDefault(const Constant('0'))();
  TextColumn get urine4 => text().nullable()();
  IntColumn get ifa4 => integer().withDefault(const Constant(0))();
}
