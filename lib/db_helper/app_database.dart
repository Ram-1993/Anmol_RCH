import 'package:anmol/models/get_master_village_res_pojo.dart';
import 'package:anmol/models/get_village_detail_response_pojo.dart'
    hide AshaDetail;
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import '../models/get_master_block_res_pojo.dart';
import '../models/get_master_facility_res_pojo.dart';
import '../tables/api_logs.dart';

import '../models/get_nhm_response_pojo.dart';
import '../tables/health_blocks.dart';
import '../tables/health_facilities.dart';
import '../tables/health_sub_faclility.dart';
import '../tables/response_data.dart';
import '../tables/sync_progress_table.dart';
import '../tables/village.dart';
import '../tables/village_dets.dart';
import '../tables/app_state_tables.dart';
import '../tables/asha_details.dart';
import '../tables/asha_dets_nic.dart';
import 'connection.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    SyncProgressTable,
    State,
    ResponseData,
    ApiLogs,
    AshaDetsNic,
    VillageDets,
    AshaDetails,
    Villages,
    HealthSubFacility,
    HealthFacilities,
    Healthblocks,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(connect());

  @override
  int get schemaVersion => 1;

  // ✅ Delete all (for testing)
  Future<int> clearAnmDetails() => delete(ashaDetsNic).go();

  // insert into AshaDetsNic table
  Future<void> insertAnmDetails(NhmDetail detail, String anmId) async {
    final entry = AshaDetsNicCompanion.insert(
      stateCode: detail.stateCode.toString(),
      stateName: detail.StateName ?? '',
      districtCode: detail.districtCode.toString(),
      districtName: detail.districtNameEng ?? '',
      healthBlockCode: detail.HealthBlock_Code.toString(),
      blockName: detail.Block_Name_E ?? '',
      healthFacilityCode: detail.HealthFacilty_Code.toString(),
      phcName:
      detail.PHC_NAME
          .replaceAll("'", " ")
          .replaceAll(RegExp(r"\s+"), " ")
          .trim() ??
          '',
      healthSubFacilityCode: detail.HealthSubFacility_Code.toString(),
      subPhcName:
      detail.SUBPHC_NAME_E
          .replaceAll("'", " ")
          .replaceAll(RegExp(r"\s+"), " ")
          .trim() ??
          '',
      villageCode: detail.Village_Code.toString(),
      villageName:
      detail.Village_Name.replaceAll(
        "'",
        " ",
      ).replaceAll(RegExp(r"\s+"), " ").trim() ??
          '',
      name: detail.Name ?? '',
      talukaCode: Value(detail.Taluka_Code),
      talukaName: detail.Taluka_Name.toString(),
      contactNo: detail.Contact_No ?? '',
      aadharNo: detail.Aadhaar_No.toString(),
      ashaName: '',
      ashaId: '',
      ruralUrban: detail.Rural_Urban ?? '',
      healthFacilityType: detail.HealthFacility_Type.toString(),
      userName: '',
      pwd: '',
      asha_dets_nic_ex1: detail.type_id.toString(),
      // type_id
      districtMddsCode: detail.District_MDDSCode.toString(),
      ANM_ID: anmId,
      hprId: detail.HPRID.toString(),
      // nullable
      gender: detail.Gender ?? '',
      asha_dets_nic_ex2: '',
      healthSubFacilityMapped: detail.HealthSubFacilityMapped.toString(),
      totalVillageMapped: detail.TotalVillageMapped.toString(),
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
      (select(ashaDetsNic)
        ..where((t) => t.stateCode.isNotNull())).get();

  @override
  MigrationStrategy get migration =>
      MigrationStrategy(
        onCreate: (m) async {
          await m.createAll(); // creates all tables
        },
        onUpgrade: (m, from, to) async {
          if (from < 1) {
            await m.createTable(apiLogs); // create api_logs if missing
          }
        },
      );

  // Future<void> insertVillageDetails(VillageDetail villageDetails) async {
  //   await into(villageDets).insert(
  //     VillageDetsCompanion(
  //       villageCode: Value(villageDetails.villageCode),
  //       villageName: Value(villageDetails.villageName),
  //       // add all other fields similarly
  //     ),
  //   );
  // }

  // Insert VillageDetail

  // Optionally: insert multiple at once
  Future<void> insertMultipleAshaDetails(
      List<AshaDetailsCompanion> list,) async {
    await batch((batch) {
      batch.insertAll(ashaDetails, list, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> insertMultipleVillageDetails(
      List<VillageDetsCompanion> list,) async {
    await batch((batch) {
      batch.insertAll(villageDets, list, mode: InsertMode.insertOrReplace);
    });
  }

  /// Fetch villages grouped by village_code and sub_center_code
  Future<List<Map<String, dynamic>>> getSelectVillage() async {
    final result = await customSelect(
      '''
    SELECT DISTINCT
      village_code,
      sub_center_code,
      CASE
        WHEN HealthFacilty_Code IS NULL OR HealthFacilty_Code = '' OR HealthFacilty_Code = '0'
          THEN '0'        -- <-- normalize NULL, empty, or '0' to '0'
        ELSE HealthFacilty_Code
      END AS HealthFacilty_Code
    FROM village_dets
    ''',
      readsFrom: {villageDets},
    ).get();

    return result.map((row) => row.data).toList();
  }

  Future<List<Map<String, dynamic>>> getSelectVillageTest() async {
    final result = await customSelect(
      'SELECT * FROM village_dets',
      readsFrom: {villageDets},
    ).get();

    return result.map((row) => row.data).toList();
  }

  Future<Map<String, int>> getVillageDetails1() async {
    final result = await customSelect(
      'SELECT * FROM asha_dets_nic',
      readsFrom: {ashaDetsNic}, // ← this must be your Drift table object
    ).get();

    int healthSubFacilityMapped = 0;
    int totalVillageMapped = 0;

    if (result.isNotEmpty) {
      final row = result.first.data; // Drift row data as a map
      healthSubFacilityMapped =
          int.tryParse(row["HealthSubFacilityMapped"]?.toString() ?? "0") ?? 0;
      totalVillageMapped =
          int.tryParse(row["TotalVillageMapped"]?.toString() ?? "0") ?? 0;
    }
    return {
      "HealthSubFacilityMapped": healthSubFacilityMapped,
      "TotalVillageMapped": totalVillageMapped,
    };
  }

  // Fetch DistrictCode,healthBlockCode
  Future<Map<String, int>> getDistrictCodeAndHealthBlockCode() async {
    final result = await customSelect(
      'SELECT * FROM asha_dets_nic',
      readsFrom: {ashaDetsNic}, // ← this must be your Drift table object
    ).get();

    int healthBlockCode = 0;
    int districtCode = 0;

    if (result.isNotEmpty) {
      final row = result.first.data; // Drift row data as a map
      if (kDebugMode) {
        print("Row =>getDistrictCodeAndHealthBlockCode $row");
        // print("Row =>healthblock_code ${row["HealthBlock_Code"]}");
        // print("Row =>district_code ${row["District_Code"]}");
      }
      healthBlockCode =
          int.tryParse(row["HealthBlock_Code"]?.toString() ?? "0") ?? 0;
      districtCode = int.tryParse(row["District_Code"]?.toString() ?? "0") ?? 0;
    }

    return {"HealthBlockCode": healthBlockCode, "DistrictCode": districtCode};
  }

  // Example using Drift ORM (tables are strongly typed)
  // Future<void> insertMctsVillageWithCodeZero() async {
  //   // Get distinct sub_center_codes
  //   final query = customSelect(
  //     'SELECT DISTINCT sub_center_code FROM village_dets',
  //     readsFrom: {villageDets},
  //   );
  //
  //   final rows = await query.get();
  //
  //   for (final row in rows) {
  //     final subCenterCode = row.data['sub_center_code'] as String?;
  //
  //     if (subCenterCode != null && subCenterCode.isNotEmpty) {
  //       await into(villageDets).insert(
  //         VillageDetsCompanion(
  //           villageCode: Value('0'),
  //           villageName: Value('MCTS'),
  //           vilagePopulation: Value('0'),
  //           subCenterCode: Value(subCenterCode),
  //         ),
  //         // mode:
  //         //     InsertMode.insertOrIgnore, // optional, ignores if already exists
  //       );
  //     }
  //   }
  // }

  Future<void> insertMctsVillageWithCodeZero() async {
    // Step 1: Get distinct sub_center_codes
    final rows = await customSelect(
      'SELECT DISTINCT sub_center_code FROM village_dets',
      readsFrom: {villageDets},
    ).get();

    // Step 2: Insert MCTS record for each sub_center_code
    for (final row in rows) {
      final subCenterCode = row.data['sub_center_code'] as String?;
      if (subCenterCode != null && subCenterCode.isNotEmpty) {
        await into(villageDets).insert(
          VillageDetsCompanion(
            villageCode: const Value('0'),
            villageName: const Value('MCTS'),
            vilagePopulation: const Value('0'),
            subCenterCode: Value(subCenterCode),
          ),
          mode: InsertMode.insertOrIgnore, // behaves like ignore if exists
        );
      }
    }
  }

  Future<bool> deleteNHMRecord() async {
    // Delete all rows
    final deletedCount = await delete(ashaDetsNic).go();

    // Return true if any row was deleted
    return deletedCount > 0;
  }

  Future<List<Map<String, dynamic>>> getAllVillageList1() async {
    final result = await customSelect(
      'SELECT village_code, sub_center_code, healthsubfacility_code, healthfacilty_code,HealthBlock_Code,district_code FROM village_dets GROUP BY village_code, sub_center_code',
      readsFrom: {villageDets},
    ).get();

    return result.map((row) => row.data).toList(); // each row is already a map
  }

  /// Deletes all records from 'asha_dets_nic' table
  Future<int> deleteAllVillages() async {
    return await delete(villageDets).go();
  }

  /// Get all village details
  Future<List<AshaDetsNicData>> getVillageDetails() async {
    return await select(ashaDetsNic).get();
  }

  /// Delete all NHM records
  Future<int> deleteNHMRecords() async {
    return await delete(ashaDetsNic).go();
  }

  Future<int> insertVillageDetails({
    required String villageName,
    required String villageCode,
    required String subCode,
    required String subName,
    required String facilityName,
    required String healthFacilityCode,
    required String talukaCode,
    required String blockCode,
    required String blockName,
    required String districtCode,
    required String districtName,
    required String stateCode,
    required String healthFacilityType,
  }) async {
    // 🖨️ Print all values
    // if (kDebugMode) {
    //   print('--- Inserting Village Details ---');
    //   print('Village Name      : $villageName');
    //   print('Village Code      : $villageCode');
    //   print('Sub Center Code   : $subCode');
    //   print('Sub Center Name   : $subName');
    //   print('Facility Name     : $facilityName');
    //   print('Health Facility Code : $healthFacilityCode');
    //   print('Taluka Code       : $talukaCode');
    //   print('Block Code        : $blockCode');
    //   print('Block Name        : $blockName');
    //   print('District Code     : $districtCode');
    //   print('District Name     : $districtName');
    //   print('State Code        : $stateCode');
    //   print('Health Facility Type : $healthFacilityType');
    //   print('-------------------------------');
    // }
    return into(villageDets).insert(
      VillageDetsCompanion.insert(
        villageCode: Value(villageCode),
        villageName: Value(_sanitize(villageName)),
        subCenterCode: Value(subCode),
        subCenterName: Value(_sanitize(subName)),
        facilityName: Value(_sanitize(facilityName)),
        healthFacilityCode: Value(healthFacilityCode),
        talukaCode: Value(talukaCode),
        blockCode: Value(blockCode),
        blockName: Value(blockName),
        districtCode: Value(districtCode),
        districtName: Value(districtName),
        stateCode: Value(stateCode),
        healthFacilityType: Value(healthFacilityType),
      ),
    );
  }

  Future<bool> updateVillageDetails({
    required String villageName,
    required String villageCode,
    required String subCode,
    required String subName,
    required String facilityName,
    required String healthFacilityCode,
    required String talukaCode,
    required String blockCode,
    required String blockName,
    required String districtCode,
    required String districtName,
    required String stateCode,
    required String healthFacilityType,
  }) async {
    final updatedCount =
    await (update(villageDets)
      ..where(
            (t) =>
        t.villageCode.equals(villageCode) &
        t.subCenterCode.equals(subCode),
      ))
        .write(
      VillageDetsCompanion(
        villageName: Value(_sanitize(villageName)),
        subCenterName: Value(_sanitize(subName)),
        facilityName: Value(_sanitize(facilityName)),
        healthFacilityCode: Value(healthFacilityCode),
        talukaCode: Value(talukaCode),
        blockCode: Value(blockCode),
        blockName: Value(blockName),
        districtCode: Value(districtCode),
        districtName: Value(districtName),
        stateCode: Value(stateCode),
        healthFacilityType: Value(healthFacilityType),
      ),
    );

    return updatedCount > 0;
  }

  Future<bool> updateVillage({
    required String villageCode,
    required String villagePopulation,
    required int eligibleCouples,
    required int estimatedPW,
    required int estimatedInfant,
    required String phcLL,
    required String phcMob,
    required String fruName,
    required String fruLL,
    required String fruMob,
    required String transportLL,
    required String transportMob,
    required String createdBy,
    required String createdOn,
    required String updatedBy,
    required String updatedOn,
    required String phcName,
    required String phcAddress,
    required String fruAddress,
    required int anmCount,
    required int ashaCount,
    required int awwCount,
    required int mpwCount,
  }) async {
    final updateCount =
    await (update(
      villageDets,
    )
      ..where((tbl) => tbl.villageCode.equals(villageCode))).write(
      VillageDetsCompanion(
        vilagePopulation: Value(villagePopulation),
        eligibleCouple: Value(eligibleCouples),
        estimatedPw: Value(estimatedPW),
        estimatedInfant: Value(estimatedInfant),
        pchLandline: Value(phcLL),
        phcMob: Value(phcMob),
        fruName: Value(fruName),
        fruLandline: Value(fruLL),
        fruMob: Value(fruMob),
        transportLandline: Value(transportLL),
        transportMob: Value(transportMob),
        createdBy: Value(createdBy),
        createdOn: Value(createdOn),
        updatedBy: Value(updatedBy),
        updatedOn: Value(updatedOn),
        phcName: Value(phcName),
        phcAddress: Value(phcAddress),
        fruAddress: Value(fruAddress),
        anmcount: Value(anmCount),
        ashacount: Value(ashaCount),
        awwcount: Value(awwCount),
        mpwcount: Value(mpwCount),
      ),
    );

    return updateCount > 0;
  }

  Future<int> insertAshaDetail(String villageCode,
      String ashaName,
      String ashaMob,
      String ashaCode,) async {
    if (kDebugMode) {
      print('--- Inserting Asha Details ---');
      print('asha Name      : $ashaName');
      print('Village Code      : $villageCode');
      print('ashaMob   : $ashaMob');
      print('ashaCode   : $ashaCode');

      print('-------------------------------');
    }

    final companion = AshaDetailsCompanion.insert(
      villageCode: Value(int.tryParse(villageCode)), // ✅ convert String -> int
      ashaName: Value(ashaName),
      ashaMob: Value(int.tryParse(ashaMob)),
      ashaCode: Value(int.tryParse(ashaCode)), // ✅ convert String -> int
    );
    return await into(ashaDetails).insert(companion);
  }

  Future<int> insertServerResponse({
    required String url,
    required String envelope,
    required String id,
    required String pwd,
    required String requestData,
    required String responseData1,
  }) async {
    final now = DateTime.now();
    final formatted =
        '${now.day}-${now.month}-${now.year} '
        '${now.hour}:${now.minute}:${now.second}';

    return into(responseData).insert(
      ResponseDataCompanion.insert(
        url: url,
        soapaction: envelope,
        id: id,
        pwd: pwd,
        xmlData: requestData,
        response: responseData1,
        syncTime: formatted,
      ),
    );
  }

  String _sanitize(String input) {
    return input.replaceAll("'", " ").replaceAll(RegExp(r'\s+'), " ").trim();
  }

  Future<int> deleteMasterVillage() async {
    return await delete(villages).go(); // no WHERE clause = delete all
  }

  Future<int> insertMasterVillage({
    required String districtCode,
    required String talukaCode,
    required String healthFacilityCode,
    required String healthSubFacilityCode,
    required String villageId,
    required String villageName,
    required String stateCode,
    required String healthFacilityType,
  }) {
    return into(villages).insert(
      VillagesCompanion.insert(
        distCd: districtCode,
        talCd: talukaCode,
        phcCd: healthFacilityCode,
        subPhcCd: healthSubFacilityCode,
        villageCd: villageId,
        nameE: villageName,
        stateCode: stateCode,
        healthFacilityType: healthFacilityType,
        villages1: '',
      ),
    );
  }

  Future<Map<String, String>> getAllSubCentersCodeList() async {
    final rows = await customSelect('''
    SELECT HealthFacilty_Code, sub_center_code
    FROM village_dets
    WHERE village_code <> 0
    GROUP BY sub_center_code, HealthFacilty_Code
    ''').get();

    final Map<String, String> subCenters = {};

    for (final row in rows) {
      final subCenterCode = row.data['sub_center_code']?.toString() ?? '';
      final healthFacilityCode =
          row.data['HealthFacilty_Code']?.toString() ?? '';
      subCenters[subCenterCode] = healthFacilityCode;
    }

    return subCenters;
  }

  Future<List<String>> getAllHealthFacilityCodeList() async {
    final rows = await customSelect(
      'SELECT HealthFacilty_Code FROM village_dets '
          'WHERE village_code <> 0 '
          'GROUP BY HealthFacilty_Code',
      readsFrom: {villageDets},
    ).get();

    return rows.map((row) => row.data['HealthFacilty_Code'] as String).toList();
  }

  Future<int> deleteMasterSubCenter() async {
    return await delete(healthSubFacility).go();
  }


  Future<int> insertMasterSubCenter({
    required int healtSubfacilityID,
    required String healthSubCentreName,
    required int healthFacilityCode,
    required String talukaID,
    required String districtCode,
    required String subHfrId,
  }) {
    return into(healthSubFacility).insert(
      HealthSubFacilityCompanion(
        sid: Value(healtSubfacilityID),
        // convert String to int
        nameE: Value(healthSubCentreName),
        nameG: Value(healthSubCentreName),
        pid: Value(healthFacilityCode.toString()),
        tCode: Value(talukaID),
        dCode: Value(districtCode),
        subHfrId: Value(subHfrId),
      ),
      // If you want to replace existing record on conflict (optional):
      // mode: InsertMode.insertOrReplace,
    );
  }

  Future<int> deleteMasterFacility() async {
    return await delete(healthFacilities).go();
  }


  Future<void> insertMasterFacility(Facility facility) async {
    final entry = HealthFacilitiesCompanion.insert(
      pid: Value(facility.healthFacilityId),
      // converting String -> int
      nameE: Value(facility.healthFacilityName),
      nameG: Value(facility.healthFacilityName),
      dcode: Value(facility.districtId.toString()),
      tcode: Value(facility.talukaId),
      bid: Value(facility.healthBlockId.toString()),
      facilityType: Value(facility.healthFacilityType.toString()),
      hfrId: Value(facility.hfrid),
    );
    // If you want to replace on conflict:
    // mode: InsertMode.insertOrReplace,
    final id = await into(healthFacilities).insert(entry);
    if (kDebugMode) {
      print("✅ Inserted row with ID: $id");
    }
  }

  Future<int> deleteMasterBlock() async {
    return await delete(healthblocks).go();
  }

  Future<void> insertMasterBlock(Block facility) async {
    final entry = HealthblocksCompanion.insert(
      pid: Value(facility.healthBlockId),
      nameE:Value(facility.healthBlockName),
      nameG:Value(facility.healthBlockName),
      dCode: Value(facility.districtId.toString()),
      tCode:Value(facility.talukaId),
      mddsCode: Value(facility.mddsCode.toString()),
    );
    // If you want to replace on conflict:
    // mode: InsertMode.insertOrReplace,
    final id = await into(healthblocks).insert(entry);
    if (kDebugMode) {
      print("✅ Inserted row with ID: $id");
    }
  }


}
