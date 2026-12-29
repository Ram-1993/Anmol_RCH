import 'package:drift/drift.dart';

class VhndSession extends Table {
  IntColumn get id => integer().named('ID')(); // PRIMARY KEY
  TextColumn get localId => text().named('_id').nullable()();
  TextColumn get sessionName => text().named('session_name').nullable()();
  TextColumn get sessionPlace => text().named('session_place').nullable()();
  TextColumn get sessionDueDate => text().named('session_due_date').nullable()();
  TextColumn get status => text().nullable()();
  TextColumn get motherCount => text().named('mother_count').nullable()();
  TextColumn get childCount => text().named('child_count').nullable()();
  TextColumn get sessionStatus => text().named('session_status').nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
