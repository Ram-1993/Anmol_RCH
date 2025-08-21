
import 'package:anmol/models/get_village_detail_response_pojo.dart' hide AshaDetail;
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import '../tables/api_logs.dart';

import '../models/get_nhm_response_pojo.dart';
import '../tables/response_data.dart';
import '../tables/village_dets.dart';
import '../tables/app_state_tables.dart';
import '../tables/asha_details.dart';
import '../tables/asha_dets_nic.dart';
import 'connection.dart';
part 'app_database.g.dart';


@DriftDatabase(tables: [State,ResponseData,ApiLogs,AshaDetsNic,VillageDets, AshaDetails])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(connect());

  @override
  int get schemaVersion => 1;

  // ✅ Delete all (for testing)
  Future<int> clearAnmDetails() => delete(ashaDetsNic).go();

  // insert into AshaDetsNic table
  Future<void> insertAnmDetails(NhmDetail detail) async {
    final entry = AshaDetsNicCompanion.insert(
      stateCode: detail.stateCode.toString(),
      stateName: detail.stateName ?? '',
      districtCode: detail.districtCode.toString(),
      districtName: detail.districtName ?? '',
      healthBlockCode: detail.healthBlockCode.toString(),
      blockName: detail.blockName ?? '',
      healthFacilityCode: detail.healthFacilityCode.toString(),
      phcName: detail.phcName?.replaceAll("'", " ").replaceAll(RegExp(r"\s+"), " ").trim() ?? '',
      healthSubFacilityCode: detail.healthSubFacilityCode.toString(),
      subPhcName: detail.subPhcName?.replaceAll("'", " ").replaceAll(RegExp(r"\s+"), " ").trim() ?? '',
      villageCode: detail.villageCode.toString(),
      villageName: detail.villageName?.replaceAll("'", " ").replaceAll(RegExp(r"\s+"), " ").trim() ?? '',
      name: detail.name ?? '',
      talukaCode: Value(detail.talukaCode),
      talukaName: detail.talukaName.toString(),
      contactNo: detail.contactNo ?? '',
      aadharNo: detail.aadhaarNo ?? '',
      ashaName: detail.ashaName ?? '',
      ashaId: detail.ashaId ?? '',
      ruralUrban: detail.ruralUrban ?? '',
      healthFacilityType: detail.healthFacilityType.toString(),
      userName: '',
      pwd: '',
      asha_dets_nic_ex1: detail.typeId.toString(), // type_id
      districtMddsCode: detail.districtMddsCode.toString(),
      ANM_ID: detail.anmId ?? '',
      hprId: detail.hprId.toString(), // nullable
      gender: detail.gender ?? '', asha_dets_nic_ex2: '',
    );

    final id = await into(ashaDetsNic).insert(entry);
    if (kDebugMode) {
      print("✅ Inserted row with ID: $id");
    }

    final insertedRows = await select(ashaDetsNic).get();
    for (final row in insertedRows) {
      if (kDebugMode) {
        print("Row => ${row.stateCode}, ${row.stateName}, ${row.name}");
      }
    }
  }




  // ✅ Get all ANM details
  Future<List<AshaDetsNicData>> getAllAnmDetails() =>
      (select(ashaDetsNic)..where((t) => t.stateCode.isNotNull())).get();

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll(); // creates all tables
    },
    onUpgrade: (m, from, to) async {
      if (from < 1) {
        await m.createTable(apiLogs); // create api_logs if missing
      }
    },
  );

  // Insert AshaDetail
  // Future<void> insertAshaDetails(AshaDetail ashaDetail) async {
  //   await into(ashaDetails).insert(
  //     AshaDetailsCompanion(
  //       villageCode: Value(ashaDetail.villageCode),
  //       villageName: Value(ashaDetail.villageName),
  //       ashaName: Value(ashaDetail.ashaName),
  //       ashaMob: Value(ashaDetail.ashaMob),
  //       ashaCode: Value(ashaDetail.ashaCode),
  //       ashaEx1: Value(ashaDetail.ashaEx1),
  //     ),
  //   );
  // }

  Future<void> insertVillageDetails(VillageDetail villageDetails) async {
    await into(villageDets).insert(
      VillageDetsCompanion(
        villageCode: Value(villageDetails.villageCode),
        villageName: Value(villageDetails.villageName),
        // add all other fields similarly
      ),
    );
  }

  // Insert VillageDetail

  // Optionally: insert multiple at once
  Future<void> insertMultipleAshaDetails(List<AshaDetailsCompanion> list) async {
    await batch((batch) {
      batch.insertAll(ashaDetails, list, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> insertAshaDetails(List<AshaDetail> ashaDetailsList) async {
    final companions = ashaDetailsList.map((detail) {
      return AshaDetailsCompanion.insert(
        ashaName: Value(detail.ashaName),
        ashaMob: Value(detail.ashaMob),
        ashaCode: Value(detail.ashaCode),
        villageCode: Value(detail.villageCode),
        ashaEx1: Value(detail.ashaEx1)
      );
    }).toList();

    await batch((batch) {
      batch.insertAll(ashaDetails, companions);
    });
  }


  Future<void> insertMultipleVillageDetails(List<VillageDetsCompanion> list) async {
    await batch((batch) {
      batch.insertAll(villageDets, list, mode: InsertMode.insertOrReplace);
    });
  }

}




