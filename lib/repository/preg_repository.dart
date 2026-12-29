import 'package:drift/drift.dart';
import '../db_helper/app_database.dart';
import '../models/preg_model.dart';

class PregRepository {
  final AppDatabase db;

  PregRepository(this.db);
  Future<int> insertPreg(PregModel model) {
    final companion = PregRegCompanion(
      ashaId: Value(model.ashaId),
      id: Value(model.id),
      name: Value(model.name),
      age: Value(model.age),
      ecNo: Value(model.ecNo),
      hname: Value(model.hname),
      hage: Value(model.hage),
      mobile: Value(model.mobile),
      pregComp: Value(model.pregComp),
      lmp: Value(model.lmp),
      ancCheckup: Value(model.ancCheckup),
      height: Value(model.height),
      weight: Value(model.weight),
      edd: Value(model.edd),
      dropOut: Value(0),
      utime: Value(model.regDate),
     // gps: Value(model.gps),
      anmId: Value(model.anmId),
      stateCode: Value(model.stateCode),
      districtCode: Value(model.districtCode),
      healthblockCode: Value(model.healthblockCode),
      healthfacilityCode: Value(model.healthfacilityCode),
      healthsubfacilityCode: Value(model.healthsubfacilityCode),
      villageCode: Value(model.villageCode),
      talukaCode: Value(model.talukaCode),
      rchSrNo: Value(model.rchSrNo),
      jsy: Value(model.jsy),
      crchId: Value(model.rchSrNo),
      caseNo: Value(model.caseNo),
      healthFacilityType: Value(model.healthfacilityCode),
      financialYear: Value(model.financialYear),
      regDate: Value(model.regDate),
      qrCode: Value(model.qrCode),
      whoseMobile: Value(model.whoseMobile),
      entryType: Value(model.entryType),
      hbsAgTest: Value(model.hbsAgTest),
      hbsAgDate: Value(model.hbsAgDate),
      hbsAgResult: Value(model.hbsAgResult),
      exText5: Value(model.ex_text5),
    );

    return db.into(db.pregReg).insert(companion);
  }

}