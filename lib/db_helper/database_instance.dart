import 'app_database.dart';

class DatabaseInstance {
  DatabaseInstance._();

  static final DatabaseInstance _instance = DatabaseInstance._();

  static DatabaseInstance get instance => _instance;

  late final AppDatabase _db;

  void init() {
    _db = AppDatabase(); // Uses LazyDatabase with SQLCipher
  }

  AppDatabase get db {
    assert(_db != null, 'Call DatabaseInstance.init() before using db');
    return _db;
  }
}

