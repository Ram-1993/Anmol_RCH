import 'package:drift/drift.dart';

class PendWeb extends Table {
  IntColumn get id => integer().autoIncrement().named('_id')();
  TextColumn get msg => text().named('msg').withLength(min: 0, max: 8000).nullable()();
  BoolColumn get sent => boolean().named('sent').withDefault(const Constant(false))();
  IntColumn get retry => integer().named('retry').withDefault(const Constant(0))();
  TextColumn get url => text().named('url').withLength(min: 0, max: 50).nullable()();
  IntColumn get rtype => integer().named('rtype').nullable()();
}
