import 'package:drift/drift.dart';

class Method extends Table {
  TextColumn get name => text()(); // Primary key
  TextColumn get method => text().nullable()();
  TextColumn get methodHi => text().nullable()();
  TextColumn get methodKn => text().nullable()();
  TextColumn get methodTe => text().nullable()();

  @override
  Set<Column> get primaryKey => {name};
}
