import 'package:drift/drift.dart';

class AbhaLogs extends Table {
  IntColumn get id => integer().autoIncrement()();          // id INTEGER PRIMARY KEY AUTOINCREMENT
  IntColumn get webServiceId => integer().nullable()();     // WebService_Id INTEGER
  IntColumn get stateCode => integer().nullable()();        // State_Code INTEGER
  IntColumn get registrationNo => integer().nullable()();   // Registration_No INTEGER
  IntColumn get preRegistrationId => integer().nullable()(); // Pre_Registration_ID INTEGER
  TextColumn get healthId => text().nullable()();          // HealthId TEXT
  TextColumn get healthIdNumber => text().nullable()();    // HealthIdNumber TEXT
  TextColumn get wsCallDatetime => text().nullable()();    // WS_Call_Datetime TEXT
  IntColumn get wsCallResponseCode => integer().nullable()(); // WS_Call_ResponseCode INTEGER
  TextColumn get wsResponseTimeMs => text().nullable()();  // WS_Response_time_ms TEXT
  TextColumn get wsRequestMessage => text().nullable()();  // WS_Request_Message TEXT
  TextColumn get wsResponseMessage => text().nullable()(); // WS_Response_Message TEXT
  IntColumn get createdBy => integer().nullable()();       // Created_By INTEGER
  TextColumn get createdOn => text().nullable()();         // Creared_On TEXT (note: "Creared_On" in original)
  TextColumn get ipAddress => text().nullable()();         // IP_address TEXT
  TextColumn get xForwardIp => text().nullable()();        // Xforward_IP TEXT
  TextColumn get createdExisting => text().nullable()();   // Created_Existing TEXT
  IntColumn get aadharExisting => integer().nullable()(); // Aadhar_Existing INTEGER
  TextColumn get tokenId => text().nullable()();           // Token_ID TEXT
  TextColumn get sourceId => text().nullable()();          // SourceID TEXT
  TextColumn get syncStatus => text().nullable()();        // Sync_Status TEXT
  IntColumn get mobileId => integer().nullable()();        // mobile_id INTEGER
}
