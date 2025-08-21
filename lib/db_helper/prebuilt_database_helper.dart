// import 'dart:io';
// import 'package:anmol/utils/app_logger.dart';
// import 'package:drift/drift.dart';
// import 'package:drift/native.dart';
// import 'package:flutter/services.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:path/path.dart';
// // import 'package:sqflite_sqlcipher/sqflite.dart';
//
//
//
//
//
// class PrebuiltDatabaseHelper {
//   static const String _dbName = "appnic.db";
//   static const String _dbPassword = "tjh951I9kFCbxxbY"; // 🔑 Change password
//   static Database? _database;
//
//   /// Singleton Database Getter
//   static Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }
//
//   /// Initialize Encrypted Database from Assets
//   static Future<Database> _initDatabase() async {
//     final dbPath = await _copyDatabaseFromAssets();
//     return await openDatabase(
//       dbPath,
//       password: _dbPassword,
//     );
//   }
//
//   /// Copy Prebuilt Database from Assets
//   static Future<String> _copyDatabaseFromAssets() async {
//     final dir = await getApplicationDocumentsDirectory();
//     final path = join(dir.path, _dbName);
//
//     if (!File(path).existsSync()) {
//       ByteData data = await rootBundle.load("assets/db/$_dbName");
//       await File(path).writeAsBytes(
//         data.buffer.asUint8List(),
//         flush: true,
//       );
//       AppLogger.d("✅ Database copied to $path");
//     } else {
//       AppLogger.d("✅ Database already exists at $path");
//     }
//
//     return path;
//   }
//
//   /// List All Custom Tables (Excluding sqlite_ system tables)
//   static Future<List<String>> listTables() async {
//     final db = await database;
//     final result = await db.rawQuery(
//         "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%';"
//     );
//     return result.map((row) => row['name'] as String).toList();
//   }
//
//   /// Fetch All Rows from Specific Table
//   static Future<List<Map<String, dynamic>>> fetchAll(String tableName) async {
//     final db = await database;
//     return await db.query(tableName);
//   }
//
//   /// Clone Database to Another File with Optional Password
//   static Future<void> cloneDatabase({String? newPassword}) async {
//     final sourceDbPath = await _copyDatabaseFromAssets();
//
//     final sourceDb = await openDatabase(
//       sourceDbPath,
//       password: _dbPassword,
//     );
//
//     final dir = await getApplicationDocumentsDirectory();
//     final clonePath = join(dir.path, "cloned_$_dbName");
//
//     final cloneDb = await openDatabase(
//       clonePath,
//       password: newPassword, // Can be null or new password
//       version: 1,
//       onCreate: (db, version) async {},
//     );
//
//     final tables = await sourceDb.rawQuery(
//         "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%';"
//     );
//
//     AppLogger.d("✅ Found tables: ${tables.map((e) => e['name'])}");
//
//     for (final table in tables) {
//       final tableName = table['name'] as String;
//
//       final schema = await sourceDb.rawQuery(
//         "SELECT sql FROM sqlite_master WHERE type='table' AND name=?;",
//         [tableName],
//       );
//       final createSQL = schema.first['sql'] as String;
//       await cloneDb.execute(createSQL);
//
//       final rows = await sourceDb.rawQuery("SELECT * FROM $tableName");
//       for (final row in rows) {
//         final columns = row.keys.join(',');
//         final placeholders = List.filled(row.length, '?').join(',');
//         final values = row.values.toList();
//         await cloneDb.rawInsert(
//           "INSERT INTO $tableName ($columns) VALUES ($placeholders)",
//           values,
//         );
//       }
//
//       AppLogger.d("✅ Table cloned: $tableName");
//     }
//
//     await sourceDb.close();
//     await cloneDb.close();
//
//     AppLogger.d("✅ ✅ Database cloned to $clonePath with password: ${newPassword != null ? 'YES' : 'NO'}");
//   }
// }
