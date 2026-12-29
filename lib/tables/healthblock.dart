import 'package:drift/drift.dart';

class HealthBlock extends Table {
  IntColumn get pid => integer()(); // pid
  TextColumn get nameE => text().nullable()(); // name_e
  TextColumn get nameG => text().nullable()(); // name_g
  TextColumn get hq => text().nullable()(); // hq
  TextColumn get dCode => text().nullable()(); // d_code
  TextColumn get tCode => text().nullable()(); // t_code
  TextColumn get mddsCode => text().nullable()(); // mdds_code
  TextColumn get healthblockEx1 => text().nullable()(); // healthblock_ex1

  @override
  Set<Column> get primaryKey => {pid};
}
