import 'package:drift/drift.dart';

class NdhmServiceLog extends Table {
  IntColumn get id => integer().autoIncrement()(); // ID INTEGER PRIMARY KEY AUTOINCREMENT
  IntColumn get webServiceId => integer().nullable()(); // WebService_Id INTEGER
  IntColumn get stateCode => integer().nullable()(); // State_Code INTEGER
  TextColumn get registrationNo => text().nullable()(); // Registration_No TEXT
  TextColumn get preRegistrationId => text().nullable()(); // Pre_Registration_ID TEXT
  TextColumn get healthId => text().nullable()(); // HealthId TEXT
  TextColumn get healthIdNumber => text().nullable()(); // HealthIdNumber TEXT
  DateTimeColumn get wsCallDatetime => dateTime().nullable()(); // WS_Call_Datetime DATE
  IntColumn get wsCallResponseCode => integer().nullable()(); // WS_Call_ResponseCode INTEGER
  TextColumn get wsResponseTimeMs => text().nullable()(); // WS_Response_time_ms TEXT
  TextColumn get wsRequestMessage => text().nullable()(); // WS_Request_Message TEXT
  TextColumn get wsResponseMessage => text().nullable()(); // WS_Response_Message TEXT
  IntColumn get createdBy => integer().nullable()(); // Created_By INTEGER
  DateTimeColumn get createdOn => dateTime().nullable()(); // Created_On DATE
  TextColumn get ipAddress => text().nullable()(); // IP_address TEXT
  TextColumn get xForwardIp => text().nullable()(); // Xforward_IP TEXT
  TextColumn get createdExisting => text().nullable()(); // Created_Existing TEXT
  TextColumn get aadhaarExisting => text().nullable()(); // Aadhaar_Existing TEXT
  TextColumn get tokenId => text().nullable()(); // Token_ID TEXT
  IntColumn get sourceId => integer().nullable()(); // SourceID INTEGER
  IntColumn get sent => integer().nullable()(); // Sent INTEGER
  IntColumn get retry => integer().withDefault(const Constant(1))(); // Retry INTEGER NOT NULL DEFAULT 1
  TextColumn get message => text().nullable()(); // Message TEXT
  TextColumn get uniqueKey => text().nullable()(); // UniqueKey TEXT
  IntColumn get mobileId => integer().nullable()(); // mobile_id INTEGER
  IntColumn get aadharDemoAuth => integer().nullable()(); // aadhar_demo_auth INTEGER
}
