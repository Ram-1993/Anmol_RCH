import 'package:drift/drift.dart';

class ImnciWeight extends Table {
  IntColumn get id => integer().autoIncrement()();      // Primary key AUTOINCREMENT
  IntColumn get ecId => integer().named('_id')();      // _id column
  IntColumn get babyWeight => integer().named('baby_weight')();
  DateTimeColumn get visitDate => dateTime().named('visit_date')();
  IntColumn get ageInWeeks => integer().named('age_in_weeks')();
  TextColumn get weightEx1 => text().named('weight_ex1').nullable()();
  TextColumn get infantNo => text().named('infant_no').nullable()();
}
