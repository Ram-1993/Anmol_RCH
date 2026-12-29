import 'package:drift/drift.dart';

class NdhmConsentDescription extends Table {
  TextColumn get id => text()(); // Id as TEXT
  TextColumn get name => text().nullable()(); // Name as TEXT
  IntColumn get isActive => integer().withDefault(const Constant(0))(); // Is_Active as INTEGER, default 0
}
