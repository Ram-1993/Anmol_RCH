import 'dart:ffi';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/open.dart'; // For open.overrideFor
import 'package:flutter/services.dart' show rootBundle;


/// ✅ Setup SQLCipher loading (especially for Android)
void setupSqlCipher() {
  open.overrideForAll(() {
    if (Platform.isAndroid) {
      return DynamicLibrary.open('libsqlcipher.so');
    } else if (Platform.isIOS) {
      return DynamicLibrary.process();
    } else {
      throw UnsupportedError('SQLCipher is only supported on Android/iOS');
    }
  });
}

Future<File> getDatabaseFile() async {
  final directory = await getApplicationDocumentsDirectory();
  final dbPath = p.join(directory.path, 'appnic.db');
  final dbFile = File(dbPath);

  if (!await dbFile.exists()) {
    if (kDebugMode) {
      print('✅ Copying encrypted database from assets...');
    }
    final byteData = await rootBundle.load('assets/db/appnic.db');
    final bytes = byteData.buffer.asUint8List();
    await dbFile.writeAsBytes(bytes, flush: true);
  } else {
    if (kDebugMode) {
      print('✅ Database already exists at $dbPath');
    }
  }

  return dbFile;
}


LazyDatabase connect() {
  return LazyDatabase(() async {
    setupSqlCipher();
    final file = await getDatabaseFile();
    return NativeDatabase(
      file,
      setup: (db) {
        db.execute("PRAGMA key = 'tjh951I9kFCbxxbY';");
        final version = db.select('PRAGMA cipher_version;').toList();
        if (kDebugMode) {
          print('✅ SQLCipher Active Version: $version');
        }
      },
    );
  });
}





