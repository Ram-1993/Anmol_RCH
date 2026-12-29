import 'package:drift/drift.dart';

class IdentityType extends Table {
  TextColumn get identityType => text().nullable()(); // identity_type
  IntColumn get idCode => integer()();               // id_code
  TextColumn get identityTypeEx1 => text().nullable()(); // identity_type_ex1

  @override
  Set<Column> get primaryKey => {idCode}; // id_code as primary key
}
