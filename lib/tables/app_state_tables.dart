import 'package:drift/drift.dart';

class State extends Table {
  TextColumn get stateNameEn => text().named('state_name_en')();
  IntColumn get code => integer()();
  TextColumn get stateNameHi => text().named('state_name_hi')();
  TextColumn get userId => text().named('user_id')();
  TextColumn get pwd => text().named('pwd')();
  IntColumn get status => integer().withDefault(const Constant(0))();
  IntColumn get status2 => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {code}; // ✅ Define primary key manually

}









