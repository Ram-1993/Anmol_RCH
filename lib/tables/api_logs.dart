import 'package:drift/drift.dart';

class ApiLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get requestType => text()();  // enum.name
  TextColumn get requestBody => text()();  // encrypted
  TextColumn get responseBody => text().nullable()(); // encrypted
  TextColumn get status => text().withDefault(const Constant("PENDING"))();
  IntColumn get step => integer()(); // sync step
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
