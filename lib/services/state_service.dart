// import 'package:sqflite_sqlcipher/sqflite.dart';
//
// class StateService {
//   final Database db;
//   StateService(this.db);
//
//   Future<List<Map<String, dynamic>>> getAllStates() async {
//     return await db.query('state');
//   }
//
//
//   Future<Map<String, dynamic>?> getStateByCode(int code) async {
//     final result = await db.query(
//       'state',
//       where: 'code = ?',
//       whereArgs: [code],
//     );
//     return result.isNotEmpty ? result.first : null;
//   }
// }
//
