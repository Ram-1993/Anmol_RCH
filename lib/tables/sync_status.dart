import 'package:drift/drift.dart';

class SyncStatus extends Table {
  IntColumn get id => integer().autoIncrement()(); // PRIMARY KEY
  TextColumn get msg => text().withLength(min: 1, max: 15000)(); // msg TEXT(15000) NOT NULL
  IntColumn get rchId => integer().named('rch_id').nullable()(); // rch_id INTEGER
  IntColumn get mobileId => integer().named('mobile_id').nullable()(); // mobile_id INTEGER
  TextColumn get url => text()(); // url TEXT NOT NULL
  TextColumn get message => text().nullable()(); // message TEXT
  IntColumn get sent => integer().withDefault(Constant(0))(); // sent INTEGER DEFAULT 0
  TextColumn get sync1 => text().nullable()(); // sync1 TEXT
}
