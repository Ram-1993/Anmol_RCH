import 'package:drift/drift.dart';

class BankDetails extends Table {
  IntColumn get bankCode => integer()(); // Bank code
  TextColumn get bankName => text()(); // Bank name (English)
  TextColumn get bankNameHi => text().nullable()(); // Bank name in Hindi
  TextColumn get bankNameKn => text().nullable()(); // Bank name in Kannada

  @override
  Set<Column> get primaryKey => {bankCode}; // Set bankCode as primary key
}
