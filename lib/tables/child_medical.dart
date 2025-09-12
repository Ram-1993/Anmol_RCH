import 'package:drift/drift.dart';

class ChildMedical extends Table {
  IntColumn get id => integer().autoIncrement()(); // Primary key (_id)
  IntColumn get ashaId => integer().nullable()();
  IntColumn get mobileId => integer().nullable()();
  IntColumn get villageId => integer().nullable()();
  IntColumn get rchId => integer().nullable()();
  IntColumn get crchId => integer().nullable()();
  IntColumn get anmId => integer().nullable()();
  IntColumn get immuCode => integer().nullable()();
  TextColumn get breastfeeding => text().nullable()();
  TextColumn get complentaryFeeding => text().nullable()();
  TextColumn get monthComplentaryFeeding => text().nullable()();
  DateTimeColumn get visitDate => dateTime().nullable()();
  RealColumn get childWeight => real().nullable()();
  IntColumn get duarrhoea => integer().nullable()();
  IntColumn get orsGiven => integer().nullable()();
  IntColumn get pneumonia => integer().nullable()();
  IntColumn get antibioticGiven => integer().nullable()();
  TextColumn get remarks => text().nullable()();
  IntColumn get infantNo => integer().nullable()();
  TextColumn get childMedicalEx1 => text().nullable()();
  TextColumn get childMedicalEx2 => text().nullable()();
}
