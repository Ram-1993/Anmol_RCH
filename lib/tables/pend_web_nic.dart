import 'package:drift/drift.dart';

class PendWebNic extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get msg => text().withLength(min: 0, max: 15000)();
  IntColumn get rchId => integer().nullable()();
  TextColumn get msg1 => text().withLength(min: 0, max: 15000).nullable()();
  TextColumn get sent => text().nullable()();
  TextColumn get encKey => text().nullable()();
  IntColumn get rtype => integer().nullable()();
  IntColumn get mobileId => integer().nullable()();
  TextColumn get url => text()();
  IntColumn get retry => integer().withDefault(const Constant(1))();
  TextColumn get message => text().nullable()();
  TextColumn get stateCode => text().nullable()();
  TextColumn get pendEx1 => text().nullable()();
  IntColumn get downloadStatus => integer().withDefault(const Constant(0))();
  TextColumn get syncDate => text().nullable()();
  IntColumn get caseNo => integer().nullable()();
}
