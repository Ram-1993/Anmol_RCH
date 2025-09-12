import 'package:drift/drift.dart';

class Delivery extends Table {
  IntColumn get id => integer().autoIncrement()(); // _id (PK AUTOINCREMENT)

  IntColumn get ashaId => integer().nullable()();      // asha_id
  IntColumn get mobileId => integer().nullable()();    // mobile_id
  IntColumn get rchId => integer().nullable()();       // rch_id
  TextColumn get villageId => text().nullable()();     // village_id
  TextColumn get anmId => text().nullable()();         // anm_id
  TextColumn get dob => text().nullable()();   // dob
  TextColumn get tob => text().nullable()();           // tob
  TextColumn get deliveryPlace => text().nullable()(); // delivery_place
  TextColumn get locationDelivery => text().nullable()(); // location_delivery
  TextColumn get whoConductDelivery => text().nullable()(); // who_conduct_delivery
  TextColumn get whoOther => text().nullable()();      // who_other
  TextColumn get typeOfDelivery => text().nullable()(); // type_of_delivery
  TextColumn get compDuringDelivery => text().nullable()(); // comp_during_delivery
  TextColumn get otherComp => text().nullable()();     // other_comp
  TextColumn get maternalDeath => text().nullable()(); // metarnal_death
  TextColumn get probableCause => text().nullable()(); // probable_cause
  TextColumn get otherCause => text().nullable()();    // other_cause
  IntColumn get deliveryOutcomes => integer().nullable()(); // delivery_outcomes
  IntColumn get liveBirth => integer().withDefault(const Constant(0))(); // live_birth
  IntColumn get stillBirth => integer().withDefault(const Constant(0))(); // still_birth
  TextColumn get dateDischarge => text().nullable()(); // date_discharge
  TextColumn get dischargeTime => text().nullable()(); // discharge_time
  TextColumn get jsy => text().nullable()();           // jsy
  TextColumn get jsyPayment => text().nullable()();    // jsy_payment
  TextColumn get paymentDate => text().nullable()(); // payment_date
  IntColumn get chequeNo => integer().nullable()();    // cheque_no
  TextColumn get deliveryEx1 => text().nullable()();   // delivery_ex1
  TextColumn get deliveryEx2 => text().nullable()();   // delivery_ex2
  TextColumn get deliveryEx3 => text().nullable()();   // delivery_ex3
  TextColumn get healthSubFacilityCode => text().nullable()(); // HealthSubFacility_Code
}
