import 'package:drift/drift.dart';

@DataClassName('SyncProgress')
class SyncProgressTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get apiName => text()();
  IntColumn get stepIndex => integer()();
  IntColumn get innerIndex => integer().withDefault(const Constant(0))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}