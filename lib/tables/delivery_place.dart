import 'package:drift/drift.dart';

class DeliveryPlace extends Table {
  IntColumn get id => integer().nullable()();              // id
  TextColumn get place => text().nullable()();             // place
  IntColumn get medicalReffId => integer().nullable()();   // MedicalReffID
  IntColumn get ncReffId => integer().nullable()();        // NCReffID
  IntColumn get deliveryReffId => integer().nullable()();  // DeliveryReffID
  IntColumn get pncReffId => integer().nullable()();       // PNCReffID
  IntColumn get fpAncDone => integer().nullable()();       // fpANCDone
  TextColumn get placeHi => text().nullable()();           // place_hi
}
