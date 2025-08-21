// import 'package:drift/drift.dart';
//
// import '../db_helper/app_database.dart';
// import '../db_helper/database_instance.dart';
//
//
// class StateRepository {
//   final db = DatabaseInstance.instance.db;
//
//   Future<List<StateData>> getAllStates() async {
//     return (db.select(db.state)
//       ..orderBy([
//             (t) => OrderingTerm(expression: t.stateNameEn, mode: OrderingMode.asc),
//       ]))
//         .get();
//   }
//
//   /// Insert a new response
//   Future<int> insertResponse({
//     required String url,
//     required String soapaction,
//     required String id,
//     required String pwd,
//     required String xmlData,
//     required String response,
//     required String syncTime,
//   }) async {
//     return await db
//         .into(db.responseData)
//         .insert(
//           ResponseDataCompanion(
//             url: Value(url),
//             soapaction: Value(soapaction),
//             id: Value(id),
//             pwd: Value(pwd),
//             xmlData: Value(xmlData),
//             response: Value(response),
//             syncTime: Value(syncTime),
//           ),
//         );
//   }
//
// }
