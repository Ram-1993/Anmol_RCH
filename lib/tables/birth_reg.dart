import 'package:drift/drift.dart';

class BirthReg extends Table {
  IntColumn get id => integer().autoIncrement()(); // _id as primary key
  TextColumn get ashaId => text().nullable()();
  TextColumn get villageId => text().nullable()();
  TextColumn get mobileId => text().nullable()();
  IntColumn get rchId => integer().nullable()();
  IntColumn get crchId => integer().nullable()();
  IntColumn get srNo => integer().withDefault(Constant(0))();
  DateTimeColumn get regDate => dateTime().nullable()();
  TextColumn get cname => text().nullable()();
  TextColumn get sex => text().nullable()();
  TextColumn get mname => text().nullable()();
  TextColumn get fname => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get whoseMobile => text().nullable()();
  IntColumn get mobile => integer().nullable()();
  IntColumn get aadharNo => integer().nullable()();
  DateTimeColumn get dob => dateTime().nullable()();
  RealColumn get weightBirth => real().nullable()();
  TextColumn get birthPlace => text().nullable()();
  TextColumn get placeName => text().nullable()();
  TextColumn get religion => text().nullable()();
  TextColumn get caste => text().nullable()();
  IntColumn get infantNo => integer().withDefault(Constant(1))();
  TextColumn get birthRegEx1 => text().nullable()();
  TextColumn get birthRegEx2 => text().nullable()();
  TextColumn get cQrCode => text().nullable()();
  TextColumn get pvtgTagging => text().nullable()();
  TextColumn get hbig => text().nullable()();
}
