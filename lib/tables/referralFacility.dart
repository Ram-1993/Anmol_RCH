import 'package:drift/drift.dart';

class ReferralFacilities extends Table {
  TextColumn get facility => text().named('facility')();
  IntColumn get id => integer().named('id')();
}
