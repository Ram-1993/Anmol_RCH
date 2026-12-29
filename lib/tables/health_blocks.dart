import 'package:drift/drift.dart';

class Healthblocks extends Table {

  @override
  String get tableName => "healthblock";

  IntColumn get pid => integer().nullable()();        // INTEGER
  TextColumn get nameE => text().nullable()();        // TEXT (name_e)
  TextColumn get nameG => text().nullable()();        // TEXT (name_g)
  TextColumn get hq => text().nullable()();           // TEXT (hq)
  TextColumn get dCode => text().nullable()();        // TEXT (d_code)
  TextColumn get tCode => text().nullable()();        // TEXT (t_code)
  TextColumn get mddsCode => text().nullable()();     // TEXT (mdds_code)
  TextColumn get healthblockEx1 => text().nullable()(); // TEXT (healthblock_ex1)
}