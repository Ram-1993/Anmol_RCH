import 'package:drift/drift.dart';

class PhcChcMaster extends Table {
  IntColumn get phcChc => integer().named('phc_chc').nullable()();
  TextColumn get phcChcType => text().named('phc_chc_type').nullable()();
  TextColumn get shortName => text().named('shortname').nullable()();
  TextColumn get phc1 => text().named('phc1').nullable()();
}
