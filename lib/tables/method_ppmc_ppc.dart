import 'package:drift/drift.dart';

/// Created By Nawab Singh Koli
class MethodPpmcPpc extends Table {
  TextColumn get methodEn => text()(); // Primary key
  TextColumn get methodCode => text().nullable()();
  TextColumn get ppmc => text().nullable()();
  TextColumn get ppc => text().nullable()();
  TextColumn get ppc1 => text().nullable()();
  TextColumn get methodHi => text().nullable()();
  TextColumn get methodKn => text().nullable()();
  TextColumn get methodTe => text().nullable()();

  @override
  Set<Column> get primaryKey => {methodEn};
}
