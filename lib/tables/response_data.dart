import 'package:drift/drift.dart';

class ResponseData extends Table {
  @override
  String get tableName => 'ResponseData';

  IntColumn get sno => integer().autoIncrement()();
  TextColumn get url => text().named('URL')();
  TextColumn get soapaction => text().named('soapaction')();
  TextColumn get id => text().named('id')();
  TextColumn get pwd => text().named('pwd')();
  TextColumn get xmlData => text().named('xmlData')();
  TextColumn get response => text().named('response')();
  TextColumn get syncTime => text().named('syncTime')();

}