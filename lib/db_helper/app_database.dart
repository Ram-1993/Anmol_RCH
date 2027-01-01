import 'package:anmol/utils/app_utils.dart';
import 'package:drift/drift.dart';
import 'package:easy_localization/easy_localization.dart' show DateFormat;
import 'package:flutter/foundation.dart';

import '../models/get_master_block_res_pojo.dart';
import '../models/get_master_facility_res_pojo.dart';
import '../models/immu_master_pojo.dart';
import '../tables/abha_logs.dart';
import '../tables/aefi_serious.dart';
import '../tables/anc.dart';
import '../tables/anc_visit.dart';
import '../tables/anm_log.dart';
import '../tables/api_logs.dart';

import '../models/get_nhm_response_pojo.dart';

import '../tables/asha_dets.dart';
import '../tables/bank_details.dart';
import '../tables/birth_defect.dart';
import '../tables/birth_reg.dart';
import '../tables/blood_group.dart';
import '../tables/child_medical.dart';
import '../tables/child_tracking.dart';
import '../tables/comp_sync_status.dart';
import '../tables/deathcause.dart';
import '../tables/deathcauseInfant.dart';
import '../tables/deathcause_delivery.dart';
import '../tables/deathcauseinfantpnc.dart';
import '../tables/delivery.dart';
import '../tables/delivery_outcomes.dart';
import '../tables/delivery_place.dart';
import '../tables/deliverycompl.dart';
import '../tables/deliveryconductby.dart';
import '../tables/dtype.dart';
import '../tables/ec_tracking.dart';
import '../tables/ecs.dart';
import '../tables/foetal_movement.dart';
import '../tables/health_blocks.dart';
import '../tables/health_facilities.dart';
import '../tables/health_facllity.dart';
import '../tables/health_sub_faclility.dart';
import '../tables/healthblock.dart';
import '../tables/identity_type.dart';
import '../tables/immu_master.dart';
import '../tables/imnci_weight.dart';
import '../tables/infant_details.dart';
import '../tables/infant_pnc.dart';
import '../tables/method.dart';
import '../tables/method_ppmc_ppc.dart';
import '../tables/mother_pnc.dart';
import '../tables/ndhm_consent_description.dart';
import '../tables/ndhm_service_description.dart';
import '../tables/ndhm_service_log.dart';
import '../tables/pend_web.dart';
import '../tables/pend_web_nic.dart';
import '../tables/phc_chc_master.dart';
import '../tables/preg_reg.dart';
import '../tables/pregnant_women.dart';
import '../tables/referralFacility.dart';
import '../tables/religion_code.dart';
import '../tables/response_data.dart';
import '../tables/sync_progress_table.dart';
import '../tables/sync_status.dart';
import '../tables/t_ndhm_aadhar_exists.dart';

import '../tables/t_ndhmservices.dart';
import '../tables/total_count.dart';
import '../tables/vhnd_session.dart';
import '../tables/village.dart';
import '../tables/village_dets.dart';
import '../tables/app_state_tables.dart';
import '../tables/asha_details.dart';
import '../tables/asha_dets_nic.dart';
import '../tables/whose_mobile_child.dart';
import 'connection.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    AbhaLogs,
    AefiSerious,
    Anc,
    AncVisit,
    AnmLog,
    ApiLogs,
    State,
    AshaDetails,
    AshaDets,
    AshaDetsNic,
    BankDetails,
    BirthDefect,
    BirthReg,
    BloodGroup,
    ChildMedical,
    ChildTracking,
    CompSyncStatus,
    DeathCause,
    DeathCauseDelivery,
    DeathCauseInfant,
    DeathCauseInfantPnc,
    Delivery,
    DeliveryOutcomes,
    DeliveryPlace,
    DeliveryCompl,
    DeliveryConductBy,
    Dtype,
    EcTracking,
    Ecs,
    FoetalMovement,
    Healthblocks,
    HealthFacilities,
    HealthFacllity,
    HealthSubFacility,
    HealthBlock,
    IdentityType,
    ImmuMaster,
    ImnciWeight,
    InfantDetails,
    InfantPnc,
    Method,
    MotherPnc,
    NdhmConsentDescription,
    NdhmServiceDescription,
    NdhmServiceLog,
    PendWeb,
    PendWebNic,
    PhcChcMaster,
    PregReg,
    PregnantWoman,
    ReferralFacilities,
    ReligionCodes,
    ResponseData,
    SyncProgressTable,
    SyncStatus,
    NDHMAadharExists,
    TNdhmservice,
    TotalCount,
    VhndSession,
    Villages,
    VillageDets,
    WhoseMobileChild,
    MethodPpmcPpc,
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
      stateName: detail.StateName,
      districtCode: detail.districtCode.toString(),
      districtName: detail.districtNameEng,
      healthBlockCode: detail.HealthBlock_Code.toString(),
      blockName: detail.Block_Name_E,
      healthFacilityCode: detail.HealthFacilty_Code.toString(),
      phcName: detail.PHC_NAME
          .replaceAll("'", " ")
          .replaceAll(RegExp(r"\s+"), " ")
          .trim(),
      healthSubFacilityCode: detail.HealthSubFacility_Code.toString(),
      subPhcName: detail.SUBPHC_NAME_E
          .replaceAll("'", " ")
          .replaceAll(RegExp(r"\s+"), " ")
          .trim(),
      villageCode: detail.Village_Code.toString(),
      villageName: detail.Village_Name.replaceAll(
        "'",
        " ",
      ).replaceAll(RegExp(r"\s+"), " ").trim(),
      name: detail.Name,
      talukaCode: Value(detail.Taluka_Code),
      talukaName: detail.Taluka_Name.toString(),
      contactNo: detail.Contact_No,
      aadharNo: detail.Aadhaar_No.toString(),
      ashaName: '',
      ashaId: '',
      ruralUrban: detail.Rural_Urban,
      healthFacilityType: detail.HealthFacility_Type.toString(),
      userName: '',
      pwd: '',
      asha_dets_nic_ex1: detail.type_id.toString(),
      // type_id
      districtMddsCode: detail.District_MDDSCode.toString(),
      ANM_ID: anmId,
      hprId: detail.HPRID.toString(),
      // nullable
      gender: detail.Gender,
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
      (select(ashaDetsNic)..where((t) => t.stateCode.isNotNull())).get();

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      // Speeds up the lookups run once per downloaded record during sync and
      // on every due-list screen. Each statement is isolated so a missing
      // column in an older DB can never block app start.
      const indexes = <String>[
        'CREATE INDEX IF NOT EXISTS idx_ecs_rch_id ON ecs (rch_id)',
        'CREATE INDEX IF NOT EXISTS idx_ecs_village ON ecs (village)',
        'CREATE INDEX IF NOT EXISTS idx_ecs_rch_id_case_no ON ecs (rch_id, case_no)',
        'CREATE INDEX IF NOT EXISTS idx_preg_reg_mcts_id_case_no ON preg_reg (mcts_id, case_no)',
        'CREATE INDEX IF NOT EXISTS idx_preg_reg_crch_id ON preg_reg (crch_id)',
        'CREATE INDEX IF NOT EXISTS idx_preg_reg__id ON preg_reg (_id)',
        'CREATE INDEX IF NOT EXISTS idx_ec_tracking_rch_id_case_no_visit_no ON ec_tracking (rch_id, case_no, visit_no)',
        'CREATE INDEX IF NOT EXISTS idx_anc_mobile_id ON anc (mobile_id)',
        'CREATE INDEX IF NOT EXISTS idx_anc_rch_id_anc_visit ON anc (rch_id, anc_visit)',
        'CREATE INDEX IF NOT EXISTS idx_mother_pnc_mobile_id ON mother_pnc (mobile_id)',
        'CREATE INDEX IF NOT EXISTS idx_village_dets_village_code ON village_dets (village_code)',
      ];
      for (final sql in indexes) {
        try {
          await customStatement(sql);
        } catch (_) {}
      }
    },
    onCreate: (m) async {
      await m.createAll(); // creates all tables
    },
    onUpgrade: (m, from, to) async {
      if (from < 1) {
        await m.createTable(apiLogs); // create api_logs if missing
      }
    },
  );

  Future<int> insertEcs(EcsCompanion entry) => into(ecs).insert(entry);

  // Future<void> insertVillageDetails(VillageDetail villageDetails) async {
  //   await into(villageDets).insert(
  //     VillageDetsCompanion(
  //       villageCode: Value(villageDetails.villageCode),
  //       villageName: Value(villageDetails.villageName),
  //       // add all other fields similarly
  //     ),
  //   );
  // }
  // ✅ get all records
  Future<List<Ec>> getAllEcs() => select(ecs).get();

  // Insert VillageDetail

  // Optionally: insert multiple at once
  Future<void> insertMultipleAshaDetails(
    List<AshaDetailsCompanion> list,
  ) async {
    await batch((batch) {
      batch.insertAll(ashaDetails, list, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> insertMultipleVillageDetails(
    List<VillageDetsCompanion> list,
  ) async {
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
    int talukaCode = 0;
    int contactNo = 0;
    int healthSubFacilityCode = 0;
    int healthFacilityType = 0;
    int healthFacilityCode = 0;
    int villageCode = 0;
    int stateCode = 0;
    int typeId = 0;

    if (result.isNotEmpty) {
      final row = result.first.data; // Drift row data as a map
      // if (kDebugMode) {
      //   print("Row =>getDistrictCodeAndHealthBlockCode $row");
      //   // print("Row =>healthblock_code ${row["HealthBlock_Code"]}");
      //   // print("Row =>district_code ${row["District_Code"]}");
      // }
      stateCode = int.tryParse(row["State_Code"]?.toString() ?? "0") ?? 0;
      healthBlockCode =
          int.tryParse(row["HealthBlock_Code"]?.toString() ?? "0") ?? 0;
      districtCode = int.tryParse(row["District_Code"]?.toString() ?? "0") ?? 0;
      talukaCode = int.tryParse(row["Taluka_Code"]?.toString() ?? "0") ?? 0;
      healthFacilityCode =
          int.tryParse(row["HealthFacilityCode"]?.toString() ?? "0") ?? 0;
      contactNo = int.tryParse(row["Contact_no"]?.toString() ?? "0") ?? 0;
      healthSubFacilityCode =
          int.tryParse(row["HealthSubFacility_Code"]?.toString() ?? "0") ?? 0;
      healthFacilityType =
          int.tryParse(row["HealthFacility_Type"]?.toString() ?? "0") ?? 0;
      villageCode = int.tryParse(row["Village_Code"]?.toString() ?? "0") ?? 0;
      typeId = int.tryParse(row["asha_dets_nic_ex1"]?.toString() ?? "0") ?? 0;
    }

    return {
      "StateCode": stateCode,
      "HealthBlockCode": healthBlockCode,
      "DistrictCode": districtCode,
      'talukaCode': talukaCode,
      'HealthFacilityCode': healthFacilityCode,
      'HealthFacilityType': healthFacilityType,
      'ContactNo': contactNo,
      'HealthSubFacilityCode': healthSubFacilityCode,
      'VillageCode': villageCode,
      'TypeId': typeId,
    };
  }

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
        await (update(villageDets)..where(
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
        )..where((tbl) => tbl.villageCode.equals(villageCode))).write(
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

  Future<int> insertAshaDetail({
    required String villageCode,
    required String ashaMob,
    required String ashaCode,
    required String ashaName,
  }) async {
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
    if (kDebugMode) {
      print('--- Inserting Facility ---');
      print('Health Facility ID (pid): ${facility.healthFacilityId}');
      print(
        'Health Facility Name (nameE/nameG): ${facility.healthFacilityName}',
      );
      print('District ID (dcode): ${facility.districtId}');
      print('Taluka ID (tcode): ${facility.talukaId}');
      print('Health Block ID (bid): ${facility.healthBlockId}');
      print('Facility Type: ${facility.healthFacilityType}');
      print('HFR ID (hfrId): ${facility.hfrid}');
      print('---------------------------');
    }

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
      nameE: Value(facility.healthBlockName),
      nameG: Value(facility.healthBlockName),
      dCode: Value(facility.districtId.toString()),
      tCode: Value(facility.talukaId),
      mddsCode: Value(facility.mddsCode.toString()),
    );
    // If you want to replace on conflict:
    // mode: InsertMode.insertOrReplace,
    final id = await into(healthblocks).insert(entry);
    if (kDebugMode) {
      print("✅ Inserted row with ID: $id");
    }
  }

  Future<int> deleteImmuMasterData() async {
    return await delete(immuMaster).go();
  }

  Future<void> insertImmuMasterData(Immunization facility) async {
    final entry = ImmuMasterCompanion.insert(
      immuOrder: facility.immuOrder,
      immuName: facility.immuName,
      flag: facility.flag,
      immuCode: Value(facility.immuCode),
    );
    // If you want to replace on conflict:
    // mode: InsertMode.insertOrReplace,
    final id = await into(immuMaster).insert(entry);
    if (kDebugMode) {
      print("✅ Inserted row with ID: $id");
    }
  }

  /// Type-safe generic update method
  Future<bool> updateField(String villageCode, String column, int value) async {
    final query = update(villageDets)
      ..where((t) => t.villageCode.equals(villageCode));

    switch (column) {
      case "ec_count":
        return (await query.write(
              VillageDetsCompanion(ecCount: Value(value)),
            )) >
            0;
      case "ec_tracking_count":
        return (await query.write(
              VillageDetsCompanion(ecTrackingCount: Value(value)),
            )) >
            0;
      case "pw_count":
        return (await query.write(
              VillageDetsCompanion(pwCount: Value(value)),
            )) >
            0;
      case "pw_medical_count":
        return (await query.write(
              VillageDetsCompanion(pwMedicalCount: Value(value)),
            )) >
            0;
      case "anc_count":
        return (await query.write(
              VillageDetsCompanion(ancCount: Value(value)),
            )) >
            0;
      case "delivery_count":
        return (await query.write(
              VillageDetsCompanion(deliveryCount: Value(value)),
            )) >
            0;
      case "pnc_count":
        return (await query.write(
              VillageDetsCompanion(pncCount: Value(value)),
            )) >
            0;
      case "infant_count":
        return (await query.write(
              VillageDetsCompanion(infantCount: Value(value)),
            )) >
            0;
      case "infant_pnc_count":
        return (await query.write(
              VillageDetsCompanion(infantPncCount: Value(value)),
            )) >
            0;
      case "child_registration_count":
        return (await query.write(
              VillageDetsCompanion(childRegistrationCount: Value(value)),
            )) >
            0;
      case "vaccination_count":
        return (await query.write(
              VillageDetsCompanion(vaccinationCount: Value(value)),
            )) >
            0;
      case "child_medical_count":
        return (await query.write(
              VillageDetsCompanion(childMedicalCount: Value(value)),
            )) >
            0;
      default:
        throw ArgumentError("Unknown column: $column");
    }
  }

  Future<int> getAllECRegCount() async {
    final result = await customSelect(
      'SELECT SUM(ec_count) AS total FROM village_dets',
      readsFrom: {villageDets},
    ).getSingle();

    return result.data['total'] as int? ?? 0;
  }

  Future<String> getResumeVillageCodeForEcReg(
    List<String> villageCodeList,
  ) async {
    for (final code in villageCodeList) {
      // AppLogger.e('Code: $code', tag: 'getResumeVillageCodeForEcReg');
      final result = await customSelect(
        'SELECT village_code FROM village_dets WHERE village_code = ? AND ec_count_download_status = 0 LIMIT 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).getSingleOrNull();
      // AppLogger.e('result: ${result!.data['village_code']}', tag: 'getResumeVillageCodeForEcReg');
      if (result != null) {
        return result.data['village_code']; // first match
      }
    }
    return ''; // no match found
  }

  Future<int> getLoadedCountsForEcReg(List<String> villageCodeList) async {
    int count = 0;

    for (final villageCode in villageCodeList) {
      final result = await customSelect(
        'SELECT ec_count FROM village_dets WHERE village_code = ? AND ec_count_download_status = 1 LIMIT 1',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets},
      ).getSingleOrNull();

      if (result != null) {
        count += result.read<int>('ec_count');
        break; // ✅ same as your Java code (stop after first found)
      }
    }

    return count;
  }

  // Future<int> getLoadedCountsForEcReg(List<String> villageCodeList) async {
  //   int count = 0;
  //
  //   for (final code in villageCodeList) {
  //     final result =
  //         await (select(villageDets)
  //               ..where(
  //                 (tbl) =>
  //                     tbl.villageCode.equals(code) &
  //                     tbl.ecCountDownloadStatus.equals(1),
  //               )
  //               ..limit(1))
  //             .getSingleOrNull();
  //
  //     if (result != null) {
  //       count += result.ecCount;
  //       break; // stop after first match, same as Java
  //     }
  //   }
  //
  //   return count;
  // }

  // Future<String> getVillageNameByVillageCode(String villageCode) async {
  //   final query = await customSelect(
  //     'SELECT village_name FROM village_dets WHERE village_code = ?',
  //     variables: [Variable<String>(villageCode)],
  //     readsFrom: {villageDets},
  //   ).getSingleOrNull();
  //
  //   if (query == null) return '';
  //
  //   final rawName = query.data['village_name'] as String? ?? '';
  //   final parts = rawName.split('(');
  //   final villageName = parts.isNotEmpty ? parts.first.trim() : '';
  //
  //   return villageName;
  // }

  Future<String> getVillageNameByVillageCode(String villageCode) async {
    final results = await customSelect(
      'SELECT village_name FROM village_dets WHERE village_code = ?',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).get();

    final first = results.isNotEmpty ? results.first : null;
    if (first == null) return "";

    final villageName = first.data['village_name'] as String;
    return villageName.split("(").first.trim();
  }

  // Future<String> getVillageNameByVillageCode(String villageCode) async {
  //   final result = await customSelect(
  //     'SELECT village_name FROM village_dets WHERE village_code = ?',
  //     variables: [Variable.withString(villageCode)], // use withString if TEXT
  //     readsFrom: {villageDets},
  //   ).getSingleOrNull();
  //
  //   if (result == null) return "";
  //
  //   // Extract column value
  //   final villageName = result.data['village_name'] as String;
  //
  //   // Apply the same split logic as Java
  //   final name = villageName.split("(").first.trim();
  //
  //   return name;
  // }

  Future<int> getECTrackingCountByVillageCode(String villageCode) async {
    final rows = await customSelect(
      'SELECT ec_tracking_count FROM village_dets WHERE village_code = ?',
      variables: [Variable<String>(villageCode)],
      readsFrom: {villageDets},
    ).get();

    if (rows.isEmpty) return 0;

    // If multiple rows exist, take the FIRST one
    return rows.first.data['ec_tracking_count'] as int;
  }

  Future<int> getECRegCountByVillageCode(String villageCode) async {
    final results = await customSelect(
      'SELECT ec_count FROM village_dets WHERE village_code = ?',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).get();

    if (results.isEmpty) return 0;

    final count = results.first.data['ec_count'] as int;
    return count;
  }

  // Future<int> getECRegCountByVillageCode(String villageCode) async {
  //   final result = await customSelect(
  //     'SELECT ec_count FROM village_dets WHERE village_code = ?',
  //     variables: [Variable.withString(villageCode)],
  //     // use withString if village_code is TEXT
  //     readsFrom: {villageDets},
  //   ).getSingleOrNull();
  //
  //   if (result == null) return 0;
  //
  //   final count = result.data['ec_count'] as int;
  //   return count;
  // }

  Future<int> getPWRegCountByVillageCode(String villageCode) async {
    final result = await customSelect(
      'SELECT pw_count FROM village_dets '
      'WHERE village_code = ? '
      'LIMIT 1',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).getSingleOrNull();

    if (result == null) return 0;

    return result.data['pw_count'] as int;
  }

  Future<int> serverEcReg({
    String? nameWife,
    String? wifeAge,
    String? nameHusband,
    String? husAge,
    String? address,
    String? whoseMobile,
    String? mobileNo,
    String? caste,
    String? religion,
    String? bplApl,
    String? maleChildLive,
    String? femaleChildLive,
    String? maleChildBorn,
    String? femaleChildBorn,
    String? youngChildYear,
    String? youngChildMonth,
    String? pregnant,
    String? aadharNo,
    String? husbandAadhar,
    String? ashaId,
    String? anmId,
    String? registerSrno,
    String? registrationNo,
    String? dateRegis,
    String? financialYr,
    String? village,
    String? caseNo,
    String? husMarryAge,
    String? wifeMarryAge,
    String? youngChildGender,
    String? ecNo,
    String? healthSubFacilityCode,
    String? deleteMother,
    String? entryType,
    String? birthDate,
    String? pvtg,
  }) async {
    return await into(ecs).insert(
      EcsCompanion.insert(
        name: Value(nameWife),
        age: Value(int.parse(wifeAge!)),
        hname: Value(nameHusband),
        hage: Value(int.parse(husAge!)),
        address: Value(address),
        whoseMobile: Value(whoseMobile),
        mobile: Value(mobileNo),
        caste: Value(caste),
        religion: Value(religion),
        bpl: Value(bplApl),
        aliveSon: Value(int.parse(maleChildLive!)),
        aliveDaughter: Value(int.parse(femaleChildLive!)),
        childrenBornMale: Value(int.parse(maleChildBorn!)),
        childrenBornFemale: Value(int.parse(femaleChildBorn!)),
        ychildYear: Value(int.parse(youngChildYear!)),
        ychildMonth: Value(int.parse(youngChildMonth!)),
        pregnant: Value(pregnant),
        adhar: Value(int.parse(aadharNo!)),
        hadhar: Value(int.parse(husbandAadhar!)),
        ashaId: Value(int.parse(ashaId!)),
        visitNo: const Value(0),
        rchSrNo: Value(int.parse(registerSrno!)),
        rchId: Value(int.parse(registrationNo!)),
        surveyDate: Value(dateRegis),
        exText2: Value(dateRegis),
        financialYear: Value(financialYr),
        village: Value(village),
        caseNo: Value(int.parse(caseNo!)),
        marriageYear: Value(int.parse(husMarryAge!)),
        ageAtMarriage: Value(int.parse(wifeMarryAge!)),
        csex: Value(youngChildGender),
        ecNo: Value(int.parse("${ecNo}1")),
        // same as Java
        healthSubFacilityCode: Value(healthSubFacilityCode),
        entryType: Value(entryType),
        wifeDob: Value(birthDate),
        pvtgTagging: Value(pvtg),
      ),
    );
  }

  Future<String> getCaseNoFromEcs1(String registrationNo) async {
    try {
      final result = await customSelect(
        'SELECT case_no FROM ecs WHERE rch_id = ?',
        variables: [Variable.withString(registrationNo)],
        // use withInt if rch_id is INTEGER
        readsFrom: {ecs}, // ecs = your Drift table
      ).getSingleOrNull();
      if (result == null) return "0";

      final caseNo = result.data['case_no'] as String?;
      return caseNo ?? "0";
    } catch (e, stack) {
      if (kDebugMode) {
        print("Error in getCaseNoFromEcs: $e");
        print('stack : $stack');
      }
      return "0";
    }
  }

  Future<String> getCaseNoFromEcs(String registrationNo) async {
    final rows = await customSelect(
      'SELECT case_no FROM ecs WHERE rch_id = ?',
      variables: [Variable.withString(registrationNo)],
      readsFrom: {ecs},
    ).get();

    if (rows.isNotEmpty) {
      return rows.first.read<String>('case_no');
    }
    return "0";
  }

  Future<bool> isMotherExist(String rchId, String caseNo) async {
    final result = await customSelect(
      'SELECT row_id FROM preg_reg WHERE mcts_id = ? AND case_no = ? ORDER BY row_id ASC LIMIT 1',
      variables: [Variable.withString(rchId), Variable.withString(caseNo)],
      readsFrom: {pregReg}, // your table reference
    ).get();

    return result.isNotEmpty;
  }

  Future<int> serverPregReg({
    required String sNo,
    required String stateCode,
    required String districtCode,
    required String ruralUrban,
    required String healthBlockCode,
    required String talukaCode,
    required String healthFacilityType,
    required String healthFacilityCode,
    required String healthSubFacilityCode,
    required String villageCode,
    required String registrationNo,
    required String financialYr,
    required String financialYear,
    required String namePW,
    required String nameH,
    required String address,
    required String registrationDate,
    required String mobileNo,
    required String mobileRelatesTo,
    required String religionCode,
    required String caste,
    required String bplApl,
    required String birthDate,
    required String age,
    required String anmId,
    required String ashaId,
    required String jsyBeneficiary,
    required String mobileID,
    required String id,
    required String ecNo,
    required String caseNo,
    required String entryType,
    required String qrCode,
  }) async {
    return await into(pregReg).insert(
      PregRegCompanion(
        rowId: Value(await getMaxRowIdPregReg()),
        mobile: Value(int.parse(mobileNo)),
        whoseMobile: Value(mobileRelatesTo),
        financialYear: Value(financialYr),
        ashaId: Value(int.tryParse(ashaId) ?? 0),
        name: Value(namePW),
        age: Value(int.tryParse(age) ?? 0),
        hname: Value(nameH),
        stateCode: Value(stateCode),
        districtCode: Value(districtCode),
        healthblockCode: Value(healthBlockCode),
        healthFacilityType: Value(healthFacilityType),
        healthfacilityCode: Value(healthFacilityCode),
        healthsubfacilityCode: Value(healthSubFacilityCode),
        villageCode: Value(int.tryParse(villageCode) ?? 0),
        talukaCode: Value(talukaCode),
        anmId: Value(int.tryParse(anmId) ?? 0),
        dstate: Value(0),
        rchSrNo: Value(int.tryParse(sNo) ?? 0),
        jsy: Value(jsyBeneficiary),
        mctsId: Value(registrationNo),
        mstate: Value(0),
        id: Value(int.tryParse(id) ?? 0),
        ecNo: Value(int.parse(ecNo)),
        qrCode: Value(qrCode),
        caseNo: Value(int.tryParse(caseNo) ?? 1),
        regDate: Value(registrationDate),
        entryType: Value(entryType),
      ),
    );
  }

  Future<int> insertPregReg({
    required String ashaId,
    required String mobileId,
    required String rchId,
    required String regDate,
    required String srNo,
    required String name,
    required String age,
    required String dob,
    required String address,
    required String hname,
    required String religion,
    required String caste,
    required String whoseMobile,
    required String mobile,
    required String anmId,
    required String villageId,
    required String bpl,
    required String entryType,
    required String pvtg,
  }) async {
    // Create a companion for the insert
    final companion = PregnantWomanCompanion(
      ashaId: Value(int.parse(ashaId)),
      mobileId: Value(int.parse(mobileId)),
      rchId: Value(int.parse(rchId)),
      regDate: Value(regDate),
      srNo: Value(srNo),
      name: Value(name),
      age: Value(int.parse(age)),
      dob: Value(dob),
      address: Value(address),
      hname: Value(hname),
      religion: Value(religion),
      caste: Value(caste),
      whoseMobile: Value(whoseMobile),
      mobile: Value(mobile),
      anmId: Value(int.parse(anmId)),
      villageId: Value(villageId),
      bpl: Value(bpl),
      entryType: Value(entryType),
      pvtgTagging: Value(pvtg),
    );

    // Insert into the table
    final rowId = await into(pregnantWoman).insert(companion);
    return rowId;
  }

  Future<int> getMaxRowIdPregReg() async {
    final result = await customSelect(
      'SELECT MAX(CAST(row_id AS INTEGER)) AS UniqueID FROM preg_reg',
    ).getSingleOrNull();

    // If result is null, return 0
    if (result == null || result.data['UniqueID'] == null) {
      return 0;
    }

    // Return the max row_id as int
    return result.data['UniqueID'] as int;
  }

  Future<int> getTotalECCount() async {
    final query = await customSelect(
      "SELECT MAX(id) as total_record FROM ecs",
      readsFrom: {ecs},
    ).getSingle();

    final value = query.data["total_record"] as int?;
    return value ?? 0;
  }

  Future<String> generateId(String stateCode, String anmId) async {
    // Get app version for MobileId
    final appVersion = await AppUtils.getAppVersionForMobileId();

    // Get total EC count (MAX id)
    final totalEC = await getTotalECCount();

    // Equivalent to Integer.parseInt(mydb.getTotalECCount()) + 1
    final nextId = totalEC + 1;

    // Concatenate all parts
    return "$appVersion$stateCode$anmId$nextId";
  }

  Future<void> updateCaseNoEcs({
    required String registrationNo,
    required String caseNo,
    required String reReg,
    required String regDate,
    required String deleteMother,
    required String entryType,
    required String wifeCurrentAge,
    required String birthDate,
    required String financialYr,
  }) async {
    // Build the update SQL dynamically
    final updateQuery =
        '''
    UPDATE ecs
    SET case_no = ?,
        pregnant = ?,
        ex_text2 = ?,
        survey_date = ?,
        age = ?,
        Entry_Type = ?,
        Wife_DOB = ?,
        financial_year = ?
        ${deleteMother.isNotEmpty ? ', Deleted_From_Server = ?' : ''}
    WHERE rch_id = ?
  ''';

    // Prepare variables
    final variables = [
      Variable.withString(caseNo),
      Variable.withString(reReg),
      Variable.withString(regDate),
      Variable.withString(regDate),
      Variable.withString(wifeCurrentAge),
      Variable.withString(entryType),
      Variable.withString(birthDate),
      Variable.withString(financialYr),
      if (deleteMother.isNotEmpty) Variable.withString(deleteMother),
      Variable.withString(registrationNo),
    ];

    // Run the update
    await customUpdate(
      updateQuery,
      variables: variables,
      updates: {ecs}, // tells Drift that ecs table is modified
    );
  }

  /*Status Check Methods*/

  /// Equivalent of ec_regCountStatusUpdate()
  Future<bool> ecRegCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final updated =
        await (update(
          villageDets,
        )..where((tbl) => tbl.villageCode.equals(villageCode))).write(
          VillageDetsCompanion(ecCountDownloadStatus: Value(downloadStatus)),
        );

    // updated = number of rows affected
    return updated > 0;
  }

  Future<int> getTotalVillageBasedECCount(String villageCode) async {
    try {
      final sql = villageCode.trim().isNotEmpty
          ? 'SELECT COUNT(*) AS cnt FROM ecs WHERE village = ?'
          : 'SELECT COUNT(*) AS cnt FROM ecs';

      final result = await customSelect(
        sql,
        variables: villageCode.trim().isNotEmpty
            ? [Variable.withString(villageCode)]
            : [],
        readsFrom: {ecs},
      ).getSingle();

      return result.data['cnt'] as int? ?? 0;
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching EC count: $e");
      }
      return 0;
    }
  }

  Future<int> getTotalVillageBasedPwCount(String villageCode) async {
    try {
      final sql = villageCode.trim().isNotEmpty
          ? 'SELECT COUNT(*) AS cnt FROM preg_reg WHERE dob IS NULL AND village_code = ?'
          : 'SELECT COUNT(*) AS cnt FROM preg_reg WHERE dob IS NULL';

      final result = await customSelect(
        sql,
        variables: villageCode.trim().isNotEmpty
            ? [Variable.withString(villageCode)]
            : [],
        readsFrom: {}, // optional, can add pregReg if defined as table
      ).getSingle();

      return result.data['cnt'] as int? ?? 0;
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching PW count: $e");
      }
      return 0;
    }
  }

  Future<int> getTotalVillageBasedChildCount(String villageCode) async {
    try {
      final sql = villageCode.trim().isNotEmpty
          ? '''
          SELECT COUNT(*) AS cnt 
          FROM preg_reg 
          WHERE dob IS NOT NULL 
            AND cname IS NOT NULL 
            AND (julianday('now') - julianday(dob) < 1825) 
            AND village_code = ?
        '''
          : '''
          SELECT COUNT(*) AS cnt 
          FROM preg_reg 
          WHERE dob IS NOT NULL 
            AND cname IS NOT NULL 
            AND (julianday('now') - julianday(dob) < 1825)
        ''';

      final result = await customSelect(
        sql,
        variables: villageCode.trim().isNotEmpty
            ? [Variable.withString(villageCode)]
            : [],
        readsFrom: {}, // Optional: can specify table if you have pregReg table
      ).getSingle();

      return result.data['cnt'] as int? ?? 0;
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching Child count: $e");
      }
      return 0;
    }
  }

  Future<bool> getEcStatus(List<String> villageCodes) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT full_download_status FROM village_dets '
        'WHERE village_code = ? AND ec_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isEmpty) return false;
    }
    return true;
  }

  Future<String> getResumeVillageCodeForEcTracking(
    List<String> villageCodeList,
  ) async {
    for (final villageCode in villageCodeList) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets WHERE village_code = ? AND ec_tracking_count_download_status = 0',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets},
      ).get();

      if (rows.isNotEmpty) {
        return rows.first.read<String>('village_code');
      }
    }
    return '';
  }

  Future<bool> ecTrackingCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final rowsUpdated = await customUpdate(
      "UPDATE village_dets "
      "SET ec_tracking_count_download_status = ? "
      "WHERE village_code = ?",
      variables: [
        Variable.withInt(downloadStatus),
        Variable.withString(villageCode),
      ],
      updates: {villageDets}, // drift table reference
    );

    return rowsUpdated > 0;
  }

  Future<int> getLoadedCountsForEcTracking(List<String> villageCodeList) async {
    var total = 0;

    for (final villageCode in villageCodeList) {
      final rows = await customSelect(
        'SELECT ec_tracking_count FROM village_dets '
        'WHERE village_code = ? AND ec_tracking_count_download_status = 1',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets},
      ).get();

      if (rows.isNotEmpty) {
        total += rows.first.read<int>('ec_tracking_count');
        break; // same as your Java code (stop after first match)
      }
    }

    return total;
  }

  Future<int> getLoadedCountsForPwReg(List<String> villageCodeList) async {
    int total = 0;

    for (final code in villageCodeList) {
      final result = await customSelect(
        'SELECT pw_count FROM village_dets '
        'WHERE village_code = ? AND pw_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();

      if (result.isNotEmpty) {
        final row = result.first.data;
        total += row['pw_count'] as int;
        break; // same as Java
      }
    }

    return total;
  }

  Future<bool> pwRegCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final updatedCount = await customUpdate(
      'UPDATE village_dets SET pw_count_download_status = ? WHERE village_code = ?',
      variables: [
        Variable.withInt(downloadStatus),
        Variable.withString(villageCode),
      ],
      updates: {
        villageDets,
      }, // optional: helps Drift know which table is updated
    );

    return updatedCount > 0;
  }

  Future<bool> serverECTracking({
    required String stateCode,
    required String districtCode,
    required String ruralUrban,
    required String healthBlockCode,
    required String talukaCode,
    required String healthFacilityType,
    required String healthFacilityCode,
    required String healthSubFacilityCode,
    required String villageCode,
    required String registrationNo,
    required String financialYr,
    required String financialYear,
    required String registerSrno,
    required String visitDate,
    required String visitNo,
    required String method,
    required String other,
    required String pregnant,
    required String mobileId,
    required String caseNo,
    required String pregnantTest,
  }) async {
    String? existDate;
    String? newMethod = method;
    String? newPregnant = pregnant;
    String? newVisitNo = visitNo;
    String newVisitDate = visitDate;

    // 🔹 Query existing record
    final rows = await customSelect(
      'SELECT visit_no, pregnant, resources, survey_date '
      'FROM ecs WHERE rch_id = ? AND case_no = ?',
      variables: [
        Variable.withString(registrationNo),
        Variable.withString(caseNo),
      ],
      readsFrom: {ecs}, // <-- ecs is your table
    ).get();

    if (rows.isNotEmpty) {
      final row = rows.first;
      existDate = row.read<String>('survey_date');

      if (existDate != null) {
        try {
          final existing = DateTime.parse(existDate);
          final incoming = DateTime.parse(visitDate);

          if (existing.compareTo(incoming) >= 0) {
            // Keep existing values
            newVisitDate = existDate;
            newMethod = row.read<String>('resources');
            newPregnant = row.read<String>('pregnant');
            newVisitNo = row.read<String>('visit_no');
          }
        } catch (e) {
          if (kDebugMode) {
            print("Date parse error: $e");
          }
        }
      }
    }

    // 🔹 Pregnant / PregnantTest handling
    if (newPregnant != null &&
        pregnantTest.isNotEmpty &&
        ((newPregnant.toUpperCase() == "D" &&
                pregnantTest.toUpperCase() == "P") ||
            (newPregnant.toUpperCase() == "N" &&
                pregnantTest.toUpperCase() == "P"))) {
      newPregnant = "Y";
    } else if (newPregnant != null &&
        pregnantTest.isNotEmpty &&
        newPregnant.toUpperCase() == "Y" &&
        pregnantTest.toUpperCase() == "N") {
      newPregnant = "N";
    }

    // 🔹 Update query
    final updated =
        await (update(ecs)..where(
              (t) =>
                  t.rchId.equals(int.parse(registrationNo)) &
                  t.caseNo.equals(int.parse(caseNo)),
            ))
            .write(
              EcsCompanion(
                pregnant: Value(newPregnant ?? ""),
                visitNo: Value(int.parse(newVisitNo ?? "")),
                resources: Value(newMethod ?? ""),
                surveyDate: Value(newVisitDate),
                pregRegStatus: Value(int.parse("0")),
              ),
            );

    return updated > 0;
  }

  Future<int> getLoadedAncCounts(List<String> villageCodes) async {
    var total = 0;
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT anc_count FROM village_dets '
        'WHERE village_code = ? AND anc_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) total += rows.first.read<int>('anc_count');
    }
    return total;
  }

  Future<int> getLoadedDeliveryCounts(List<String> villageCodes) async {
    var total = 0;
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT delivery_count FROM village_dets '
        'WHERE village_code = ? AND delivery_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) total += rows.first.read<int>('delivery_count');
    }
    return total;
  }

  Future<int> getLoadedPncCounts(List<String> villageCodes) async {
    var total = 0;
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT pnc_count FROM village_dets '
        'WHERE village_code = ? AND pnc_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) total += rows.first.read<int>('pnc_count');
    }
    return total;
  }

  Future<int> getLoadedInfantCounts(List<String> villageCodes) async {
    var total = 0;
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT infant_count FROM village_dets '
        'WHERE village_code = ? AND infant_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) total += rows.first.read<int>('infant_count');
    }
    return total;
  }

  Future<int> getLoadedVaccinationCounts(List<String> villageCodes) async {
    var total = 0;
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT vaccination_count FROM village_dets '
        'WHERE village_code = ? AND vaccination_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) total += rows.first.read<int>('vaccination_count');
    }
    return total;
  }

  /*Resume Village Methods*/
  Future<String?> getEcResumeVillageCode(List<String> villageCodes) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND ec_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) return rows.first.read<String>('village_code');
    }
    return null;
  }

  Future<String> getPwResumeVillageCode(List<String> villageCodes) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND pw_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) return rows.first.read<String>('village_code');
    }
    return '';
  }

  Future<String?> getAncResumeVillageCode(List<String> villageCodes) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND anc_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) return rows.first.read<String>('village_code');
    }
    return null;
  }

  Future<String?> getDeliveryResumeVillageCode(
    List<String> villageCodes,
  ) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND delivery_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) return rows.first.read<String>('village_code');
    }
    return null;
  }

  Future<String?> getInfantResumeVillageCode(List<String> villageCodes) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND infant_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) return rows.first.read<String>('village_code');
    }
    return null;
  }

  Future<String?> getVaccinationResumeVillageCode(
    List<String> villageCodes,
  ) async {
    for (final code in villageCodes) {
      final rows = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND vaccination_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();
      if (rows.isNotEmpty) return rows.first.read<String>('village_code');
    }
    return null;
  }

  Future<List<String>> getEcIdNew(String registrationNo) async {
    final query = customSelect(
      'SELECT id, case_no, ec_no, pregnant FROM ecs WHERE rch_id = ?',
      variables: [Variable.withString(registrationNo)],
      readsFrom: {ecs},
    );

    final row = await query.getSingleOrNull();

    if (row == null) return [];

    return [
      row.read<String>('ec_no'),
      row.read<int>('id').toString(),
      row.read<String?>('pregnant') ?? '',
      row.read<String>('case_no'),
    ];
  }

  Future<int> insertOrUpdateEcsTracking(
    String ecNo,
    String rchId,
    String caseNo,
    String mobileId,
    String visitDate,
    String pregnant,
    String pregnancyTest1,
    String resources2,
    String methodOther,
    String visitNo,
    String ashaId,
    String anmId,
    String villageId,
    String testResult1,
    String methodRecdDate,
  ) async {
    // First check if record exists
    final existing = await customSelect(
      "SELECT * FROM ec_tracking "
      "WHERE rch_id = ? AND case_no = ? AND visit_no = ?",
      variables: [
        Variable.withString(rchId),
        Variable.withString(caseNo),
        Variable.withString(visitNo),
      ],
      readsFrom: {ecTracking},
    ).get();

    final data = EcTrackingCompanion.insert(
      ecNo: Value(int.parse(ecNo)),
      rchId: Value(int.parse(rchId)),
      caseNo: Value(int.parse(caseNo)),
      mobileId: Value(int.parse(mobileId)),
      visitDate: Value(visitDate),
      pregnant: Value(pregnant.toString()),
      pregnantTest: Value(pregnancyTest1),
      method: Value(resources2),
      otherMethod: Value(methodOther),
      visitNo: Value(int.parse(visitNo)),
      ashaId: Value(ashaId),
      anmId: Value(int.parse(anmId)),
      villageId: Value(villageId),
      pregResult: Value(testResult1),
      methodRecdDate: Value(methodRecdDate),
    );

    if (existing.isNotEmpty) {
      // Update
      return customUpdate(
        "UPDATE ec_tracking SET "
        "ec_no = ?, rch_id = ?, case_no = ?, mobile_id = ?, visit_date = ?, "
        "pregnant = ?, pregnant_test = ?, method = ?, other_method = ?, "
        "visit_no = ?, asha_id = ?, anm_id = ?, village_id = ?, "
        "preg_result = ?, Method_recd_date = ? "
        "WHERE rch_id = ? AND case_no = ? AND visit_no = ?",
        variables: [
          Variable.withString(ecNo),
          Variable.withString(rchId),
          Variable.withString(caseNo),
          Variable.withString(mobileId),
          Variable.withString(visitDate),
          Variable.withString(pregnant),
          Variable.withString(pregnancyTest1),
          Variable.withString(resources2),
          Variable.withString(methodOther),
          Variable.withString(visitNo),
          Variable.withString(ashaId),
          Variable.withString(anmId),
          Variable.withString(villageId),
          Variable.withString(testResult1),
          Variable.withString(methodRecdDate),
          // where clause params
          Variable.withString(rchId),
          Variable.withString(caseNo),
          Variable.withString(visitNo),
        ],
        updates: {ecTracking},
      );
    } else {
      // Insert
      return into(ecTracking).insert(data);
    }
  }

  Future<String> getResumeVillageCodeForPwMedical(
    List<String> villageCodeList,
  ) async {
    String resumeVillageCode = '';

    for (String villageCode in villageCodeList) {
      final results = await customSelect(
        'SELECT village_code FROM village_dets WHERE village_code = ? AND pw_medical_count_download_status = 0',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets},
      ).get();

      if (results.isNotEmpty) {
        resumeVillageCode = results.first.data['village_code'] as String;
        break;
      }
      // final result = await customSelect(
      //   'SELECT village_code FROM village_dets WHERE village_code = ? AND pw_medical_count_download_status = 0',
      //   variables: [Variable.withString(villageCode)],
      //   readsFrom: {villageDets},
      // ).getSingleOrNull();
      //
      // if (result != null) {
      //   resumeVillageCode = result.data['village_code'] as String;
      //   break;
      // }
    }

    return resumeVillageCode;
  }

  Future<bool> deliveryCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final result = await customUpdate(
      'UPDATE village_dets SET delivery_count_download_status = ? WHERE village_code = ?',
      variables: [
        Variable.withInt(downloadStatus),
        Variable.withString(villageCode),
      ],
      updates: {villageDets},
    );
    return result > 0;
  }

  Future<int> getLoadedCountsForPwMedical(List<String> villageCodeList) async {
    int count = 0;

    for (String villageCode in villageCodeList) {
      final result = await customSelect(
        'SELECT pw_count FROM village_dets WHERE village_code = ? AND pw_medical_count_download_status = 1',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets}, // optional for analyzer
      ).getSingleOrNull();

      if (result != null) {
        count += result.data['pw_count'] as int;
        break; // exit after first match
      }
    }

    return count;
  }

  Future<int> getPwMedicalCountByVillageCode(String villageCode) async {
    final results = await customSelect(
      'SELECT pw_count FROM village_dets WHERE village_code = ?',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).get();

    if (results.isEmpty) return 0;

    final count = results.first.data['pw_count'] as int;
    return count;
  }

  // Future<int> getPwMedicalCountByVillageCode(String villageCode) async {
  //   final result = await customSelect(
  //     'SELECT pw_count FROM village_dets WHERE village_code = ?',
  //     variables: [Variable.withString(villageCode)],
  //     // use withString if village_code is TEXT
  //     readsFrom: {villageDets},
  //   ).getSingleOrNull();
  //
  //   if (result == null) return 0;
  //
  //   final count = result.data['pw_count'] as int;
  //   return count;
  // }

  // ✅ Update function (equivalent to NewServerMedical)
  Future<bool> newServerMedical({
    required String registrationNo,
    required String caseNo,
    required String ashaId,
    required String anmId,
    required String lastPregComplication,
    required String lmpDate,
    required String eddDate,
    required String hbsagTest,
    required String hbsagDate,
    required String hbsagResult,
    required String pastIllness,
  }) async {
    final updateCount =
        await (update(pregReg)..where(
              (t) =>
                  t.mctsId.equals(registrationNo) &
                  t.caseNo.equals(int.parse(caseNo)),
            ))
            .write(
              PregRegCompanion(
                ashaId: Value(int.parse(ashaId)),
                pregComp: Value(lastPregComplication),
                lmp: Value(lmpDate),
                ancCheckup: Value(0),
                miscarriage: Value(""),
                edd: Value(eddDate),
                dropOut: Value(0),
                anmId: Value(int.parse(anmId)),
                hbsAgTest: Value(hbsagTest),
                hbsAgDate: Value(hbsagDate),
                hbsAgResult: Value(hbsagResult),
                exText5: Value(pastIllness),
              ),
            );
    return updateCount > 0;
  }

  // Update method
  Future<bool> insertPregReg2({
    required String rchId,
    required String strLmp,
    required String reg12Week,
    required String strEdd,
    required String pastHealth1,
    required String illOther,
    required String bloodGroup1,
    required String totalPreg1,
    required String pregComp1,
    required String resultPreg3,
    required String compOther,
    required String ltolHealth1,
    required String lCompOther,
    required String resultPreg2,
    required String deliveryPlace1,
    required String strVdrlDate,
    required String vdrlResult1,
    required String strHivDate,
    required String hivResult1,
    required String anmId,
    required String villageCode,
    required String mobileId,
  }) async {
    final companion = PregnantWomanCompanion(
      rchId: Value(int.parse(rchId)),
      mobileId: Value(int.parse(mobileId)),
      lmpDate: Value(strLmp),
      reg12Weeks: Value(reg12Week),
      eddDate: Value(strEdd),
      pastIllness: Value(pastHealth1),
      otherPast: Value(illOther),
      bloodGroup: Value(bloodGroup1),
      totalPreg: Value(int.parse(totalPreg1)),
      lastPregComp: Value(pregComp1),
      outcomeLastPreg: Value(resultPreg3),
      otherLastComp: Value(compOther),
      lastToLastPregComp: Value(ltolHealth1),
      otherCompLastToLast: Value(lCompOther),
      outcomeLastToLast: Value(resultPreg2),
      expectedFacility: Value(deliveryPlace1),
      vdrlTestDate: Value(strVdrlDate),
      vdrlTestResult: Value(vdrlResult1),
      hivTestDate: Value(strHivDate),
      hivTestResult: Value(hivResult1),
      anmId: Value(int.parse(anmId)),
      villageId: Value(villageCode),
    );

    // Try updating first
    final rowsUpdated =
        await (update(pregnantWoman)..where(
              (tbl) =>
                  tbl.rchId.equals(int.parse(rchId)) &
                  tbl.mobileId.equals(int.parse(mobileId)),
            ))
            .write(companion);

    // If no rows updated, insert new record
    if (rowsUpdated == 0) {
      await into(pregnantWoman).insert(companion);
      return true;
    }

    return rowsUpdated > 0;
  }

  Future<List<String>> getBeneficiaryIdAncNew(
    String registrationNo,
    String caseNo,
  ) async {
    final result = await customSelect(
      'SELECT _id, case_no, ec_no, infant_no, anc_checkup '
      'FROM preg_reg WHERE mcts_id = ? AND case_no = ?',
      variables: [
        Variable.withString(registrationNo),
        Variable.withString(caseNo),
      ],
      readsFrom: {pregReg},
    ).getSingleOrNull();

    if (result != null) {
      final caseNo1 = result.read<int>('case_no');
      final id = result.read<String>('_id');
      final ecId = result.read<String>('ec_no');
      final infantNo = result.read<String>('infant_no');
      final ancCheckup = result.read<int>('anc_checkup');

      return [caseNo1.toString(), id, ecId, infantNo, ancCheckup.toString()];
    }
    return [];
  }

  // Equivalent of insertAncVisit1
  Future<int> insertAncVisit1(
    String ashaId,
    String id,
    String weight1,
    String bp1,
    String hb1,
    String urine1,
    String ifa1,
  ) async {
    // Raw insert query using customSelect
    final query = '''
      INSERT INTO anc_visit (asha_id, _id, weight1, bp1, hb1, urine1, ifa1)
      VALUES (?, ?, ?, ?, ?, ?, ?)
      RETURNING id
    ''';

    final result = await customSelect(
      query,
      variables: [
        Variable.withString(ashaId),
        Variable.withString(id),
        Variable.withString(weight1),
        Variable.withString(bp1),
        Variable.withString(hb1),
        Variable.withString(urine1),
        Variable.withString(ifa1),
      ],
      readsFrom: {ancVisit},
    ).getSingle();

    // Return inserted row id
    return result.read<int>('id');
  }

  Future<int> getAncVisitCount(String mobileId) async {
    final result = await customSelect(
      'SELECT COUNT(mobile_id) AS visit_count FROM anc WHERE mobile_id = ?',
      variables: [Variable<String>(mobileId)],
      readsFrom: {anc},
    ).getSingle();

    // return count (default 0 if null)
    return result.data['visit_count'] as int? ?? 0;
  }

  Future<bool> serverANC({
    required String registrationNo,
    required String caseNo,
    required String ancDate,
    required String ancNo,
    required bool abortionIfAny,
    required String abortionDate,
    required String maternalDeath,
    required String ttCode,
    required String tt1Date,
    required String tt2Date,
    required String ttbDate,
  }) async {
    // Step 1: Read mstate, miscarriage from preg_reg
    final result = await customSelect(
      'SELECT mstate, miscarriage FROM preg_reg WHERE mcts_id = ?',
      variables: [Variable<String>(registrationNo)],
      readsFrom: {pregReg},
    ).getSingleOrNull();

    bool mstate = result?.read<bool>('mstate') ?? false;
    bool miscarriage = result?.read<bool>('miscarriage') ?? false;

    // If you need string representation
    String mstateStr = mstate ? 'true' : 'false';
    String miscarriageStr = miscarriage ? 'true' : 'false';

    // Step 2: Build update map
    final Map<String, dynamic> updateData = {
      ancDate: ancDate, // dynamic column name
      'drop_out': 0,
      'anc_checkup': ancNo,
      'dstate': 0,
      'mis_date': abortionDate,
    };

    if (mstateStr != 'true') {
      updateData['mstate'] = mstate;
    }

    if (maternalDeath != true) {
      updateData['mstate'] = maternalDeath;
    }

    if (miscarriageStr != 'true') {
      updateData['miscarriage'] = miscarriage;
    }
    if (abortionIfAny) {
      updateData['miscarriage'] = abortionIfAny;
    }
    if (ttCode == '13') {
      updateData['tt1_date'] = tt1Date;
    } else if (ttCode == '14') {
      updateData['tt2_date'] = tt2Date;
    } else if (ttCode == '17') {
      updateData['tt_booster'] = ttbDate;
    }
    // Step 3: Run update with customUpdate
    final rowsUpdated = await customUpdate(
      'UPDATE preg_reg'
      'SET ${updateData.keys.map((k) => "$k = ?").join(', ')} '
      'WHERE mcts_id = ? AND case_no = ?',
      variables: [
        ...updateData.values.map((v) => Variable.withString(v.toString())),
        Variable<String>(registrationNo),
        Variable<String>(caseNo),
      ],
      updates: {pregReg},
    );

    return rowsUpdated > 0;
  }

  Future<bool> isAncExist(String id, String ancNumber, String ancType) async {
    final result = await customSelect(
      'SELECT COUNT(*) as cnt FROM anc WHERE mobile_id = ? AND anc_visit = ? AND anc_period = ?',
      variables: [
        Variable.withString(id),
        Variable.withString(ancNumber),
        Variable.withString(ancType),
      ],
      readsFrom: {anc},
    ).getSingleOrNull();

    final count = result?.data['cnt'] as int? ?? 0;
    return count > 0;
  }

  Future<int> insertOrUpdateAncVisit({
    required String ashaId,
    required String mobileId,
    required String rchId,
    required String villageCode,
    required String anmId,
    required String ancPlace,
    required String ancDate,
    required String ancNo,
    required String pregWeek,
    required String ancPeriod,
    required String abortion,
    required String abortionType,
    required String abortionFacility,
    required String abortionDate,
    required String weight,
    required String dia,
    required String sys,
    required String hb,
    required String urineSugar,
    required String urineAlbumin,
    required String fasting,
    required String postPrandial,
    required String tt1Date,
    required String tt2Date,
    required String ttBooster,
    required String fa,
    required String ifa,
    required String fundalHeight,
    required String foetalHeartRate,
    required String foetalPosition,
    required String foetalMovements,
    required String highRiskSymptoms,
    required String otherHighRisk,
    required String referralFacility,
    required String maternalDeath,
    required String probableCause,
    required String deathCause,
    required String placeReferral,
    required String caseNo,
  }) async {
    // Step 1: Prepare values map
    final values = <String, dynamic>{
      'asha_id': ashaId,
      'mobile_id': mobileId,
      'rch_id': rchId,
      'village_id': villageCode,
      'anm_id': anmId,
      'anc_place': ancPlace,
      'anc_date': ancDate,
      'anc_weeks': pregWeek,
      'anc_period': ancPeriod,
      'abortion': abortion,
      'abortion_type': abortionType,
      'abortion_facility': abortionFacility,
      'abortion_date': abortionDate,
      'weight': weight,
      'dia': dia,
      'sys': sys,
      'hb': hb,
      'urine_sugar': urineSugar,
      'urine_albumin': urineAlbumin,
      'fasting': fasting,
      'post_prandial': postPrandial,
      'tt1_date': tt1Date,
      'tt2_date': tt2Date,
      'tt_booster': ttBooster,
      'fa_tabs': fa,
      'ifa_tabs': ifa,
      'fundal_height': fundalHeight,
      'foetal_heart_rate': foetalHeartRate,
      'foetal_position': foetalPosition,
      'foetal_movements': foetalMovements,
      'high_risk_symptoms': highRiskSymptoms,
      'other_high_risk': otherHighRisk,
      'referral_facility': referralFacility,
      'maternal_death': maternalDeath,
      'probable_cause': probableCause,
      'death_cause': deathCause,
      'place_refferal': placeReferral,
      'anc_visit': ancNo,
      'anc_ex1': caseNo,
    };

    // Step 2: Check if record exists
    final query = rchId.isNotEmpty && rchId != "0"
        ? 'SELECT * FROM anc WHERE rch_id = ? AND anc_visit = ? AND anc_ex1 = ?'
        : 'SELECT * FROM anc WHERE mobile_id = ? AND anc_visit = ?';

    final params = rchId.isNotEmpty && rchId != "0"
        ? [
            Variable<String>(rchId),
            Variable<String>(ancNo),
            Variable<String>(caseNo),
          ]
        : [Variable<String>(mobileId), Variable<String>(ancNo)];

    final existing = await customSelect(
      query,
      variables: params,
      readsFrom: {anc}, // assumes you have an anc table
    ).get();

    // Step 3: Insert or update
    if (existing.isNotEmpty) {
      // Update
      final updateQuery = rchId.isNotEmpty && rchId != "0"
          ? 'UPDATE anc SET ${values.keys.map((k) => "$k = ?").join(", ")} WHERE rch_id = ? AND anc_visit = ? AND anc_ex1 = ?'
          : 'UPDATE anc SET ${values.keys.map((k) => "$k = ?").join(", ")} WHERE mobile_id = ? AND anc_visit = ?';

      final updateParams = [
        ...values.values.map((v) => Variable.withString(v.toString())),
        if (rchId.isNotEmpty && rchId != "0") Variable<String>(rchId),
        if (rchId.isNotEmpty && rchId != "0") Variable<String>(ancNo),
        if (rchId.isNotEmpty && rchId != "0") Variable<String>(caseNo),
        if (rchId.isEmpty || rchId == "0") Variable<String>(mobileId),
        if (rchId.isEmpty || rchId == "0") Variable<String>(ancNo),
      ];

      await customUpdate(updateQuery, variables: updateParams, updates: {anc});
      return 1; // updated
    } else {
      // Insert
      final insertQuery =
          'INSERT INTO anc (${values.keys.join(", ")}) VALUES (${values.keys.map((_) => "?").join(", ")})';

      await customInsert(
        insertQuery,
        variables: values.values
            .map((v) => Variable.withString(v.toString()))
            .toList(),
        updates: {anc},
      );
      return 1; // inserted
    }
  }

  Future<bool> updatePancStatusUpdate(String rchId, int caseNo) async {
    // Update query
    const query = '''
    UPDATE ecs 
    SET pregnant = ?, case_no = ? 
    WHERE rch_id = ? AND case_no = ?
  ''';

    // Execute update
    final rowsUpdated = await customUpdate(
      query,
      variables: [
        const Variable<String>('S'), // pregnant = "S"
        Variable<int>(caseNo), // case_no = caseNo
        Variable<String>(rchId), // rch_id = rchId
        Variable<int>(caseNo), // case_no condition
      ],
      updates: {ecs}, // assumes ecs is your drift table reference
    );

    return rowsUpdated > 0;
  }

  Future<bool> ancCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final updated = await customUpdate(
      'UPDATE village_dets SET anc_count_download_status = ? WHERE village_code = ?',
      variables: [Variable<int>(downloadStatus), Variable<String>(villageCode)],
      updates: {villageDets},
    );

    return updated > 0;
  }

  Future<String> getResumeVillageCodeForDelivery(
    List<String> villageCodeList,
  ) async {
    String resumeVillageCode = "";

    for (final villageCode in villageCodeList) {
      final result = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND delivery_count_download_status = 0 LIMIT 1',
        variables: [Variable<String>(villageCode)],
        readsFrom: {villageDets}, // <-- your Drift table
      ).getSingleOrNull();

      if (result != null) {
        resumeVillageCode = result.read<String>('village_code');
        break;
      }
    }

    return resumeVillageCode;
  }

  Future<int> getLoadedCountsForDelivery(List<String> villageCodeList) async {
    int count = 0;

    for (final villageCode in villageCodeList) {
      final result = await customSelect(
        'SELECT delivery_count FROM village_dets '
        'WHERE village_code = ? AND delivery_count_download_status = 1 LIMIT 1',
        variables: [Variable<String>(villageCode)],
        readsFrom: {villageDets}, // your Drift table
      ).getSingleOrNull();

      if (result != null) {
        count += result.read<int>('delivery_count');
        break; // stop after first match
      }
    }

    return count;
  }

  Future<List<String>> getBeneficiaryIdANCNew(
    String registrationNo,
    String caseNo,
  ) async {
    final result = await customSelect(
      'SELECT _id, case_no, ec_no, infant_no, anc_checkup '
      'FROM preg_reg '
      'WHERE mcts_id = ? AND case_no = ?',
      variables: [
        Variable.withString(registrationNo),
        Variable.withString(caseNo),
      ],
      readsFrom: {pregReg}, // your preg_reg table
    ).getSingleOrNull();

    if (result == null) return [];

    final recordsList = <String>[
      (result.read<int>('case_no')).toString(),
      result.read<String>('_id'),
      result.read<String>('ec_no'),
      result.read<String>('infant_no'),
      (result.read<int>('anc_checkup')).toString(),
    ];

    return recordsList;
  }

  Future<String?> getIdFromEcs(String registrationNo, String caseNo) async {
    final query = customSelect(
      'SELECT id FROM ecs WHERE rch_id = ?',
      variables: [Variable.withString(registrationNo)],
      readsFrom: {ecs},
    );

    final result = await query.getSingleOrNull();
    if (result == null) return null;
    return result.data['id'].toString();
  }

  Future<void> insertInfantDetails({
    required String ashaId,
    required String mobileId,
    required String rchId,
    required String crchId,
    required String villageId,
    required String anmId,
    required String infantTerm,
    required String corticosteroid,
    required String sex,
    required String babyCried,
    required String resuscitation,
    required String higherFacility,
    required String birthDefect,
    required String otherBirthDefect,
    required String weight,
    required String breastFeeding,
    required String opv0,
    required String bcg,
    required String hepb0,
    required String vitk,
    required String name,
    required String infantNo,
    required String hbig,
  }) async {
    await into(infantDetails).insert(
      InfantDetailsCompanion.insert(
        ashaId: Value(ashaId),
        mobileId: Value(int.parse(mobileId)),
        rchId: Value(int.parse(rchId)),
        crchId: Value(int.parse(crchId)),
        villageId: Value(villageId),
        anmId: Value(anmId),
        infantTerm: Value(infantTerm),
        corticosteroid: Value(int.parse(corticosteroid)),
        sex: Value(sex),
        babyCried: Value(babyCried),
        resuscitation: Value(resuscitation),
        higherFacility: Value(higherFacility),
        birthDefect: Value(birthDefect),
        otherBirthDefect: Value(otherBirthDefect),
        weight: Value(weight),
        breastFeeding: Value(breastFeeding),
        opv0: Value(opv0),
        bcg: Value(bcg),
        hepb0: Value(hepb0),
        vitk: Value(vitk),
        name: Value(name),
        infantNo: Value(int.parse(infantNo)),
        hbig: Value(hbig),
      ),
    );
  }

  Future<String?> getBeneficiaryMobileNumber(String id) async {
    final query = customSelect(
      'SELECT mobile FROM preg_reg WHERE _id = ?',
      variables: [Variable.withString(id)],
      readsFrom: {pregReg},
    );

    final result = await query.getSingleOrNull();
    if (result == null) return null;

    // Fetch value by column name
    return result.data['mobile'] as String?;
  }

  Future<bool> updateReRegStatus(String rchId, String caseNo) async {
    try {
      // Using Drift's update query
      final updatedRows =
          await (update(ecs) // ecs is your Drift table
                ..where(
                  (tbl) =>
                      tbl.rchId.equals(int.parse(rchId)) &
                      tbl.caseNo.equals(int.parse(caseNo)),
                ))
              .write(EcsCompanion(pregnant: Value('S')));

      return updatedRows > 0;
    } catch (e) {
      if (kDebugMode) {
        print('Error in updateReRegStatus: $e');
      }
      return false;
    }
  }

  Future<bool> serverDelivery(
    String registrationNo,
    String deliveryDate,
    String deliveryPlace,

    String deliveryType,

    String liveBirth,

    String deliveryComplication,

    String caseNo,
    String financialYear,
  ) async {
    try {
      final updatedRows =
          await (update(pregReg) // pregReg is your Drift table
                ..where(
                  (tbl) =>
                      tbl.mctsId.equals(registrationNo) &
                      tbl.caseNo.equals(int.parse(caseNo)),
                ))
              .write(
                PregRegCompanion(
                  dob: Value(deliveryDate),
                  mstate: Value(
                    deliveryComplication.trim().toUpperCase() == 'G' ? 1 : 0,
                  ),
                  dplace: Value(deliveryPlace),
                  dtype: Value(deliveryType),
                  dstate: Value(1),
                  dropOut: Value(0),
                  liveBirth: Value(int.tryParse(liveBirth) ?? 0),
                  infantNo: Value(0),
                  exText2: Value(financialYear),
                ),
              );

      return updatedRows > 0;
    } catch (e) {
      if (kDebugMode) {
        print('Error in ServerDelivery: $e');
      }
      return false;
    }
  }

  Future<int> insertDelivery(
    String ashaId,
    String id,
    String rchId,
    String villageCode,
    String anmId,
    String strDob,
    String dobTime1,
    String dPlace1,
    String locationDelivery,
    String deliveryMan1,
    String dOther,
    String dtype1,
    String comp1,
    String compOther,
    String mstate1,
    String deathCause1,
    String totalBirth,
    String liveBirth,
    String stillBirth,
    String strDischarge,
    String dischargeTime1,
    String jsy1,
    String jsyPayment,
    String chequeNo,
    String deliveryLoc1,
    String healthSubFacilityCode,
  ) async {
    try {
      return await into(delivery).insert(
        DeliveryCompanion(
          ashaId: Value(int.parse(ashaId)),
          mobileId: Value(int.parse(id)),
          rchId: Value(int.parse(rchId)),
          villageId: Value(villageCode),
          anmId: Value(anmId),
          dob: Value(strDob),
          tob: Value(dobTime1),
          deliveryPlace: Value(dPlace1),
          locationDelivery: Value(locationDelivery),
          whoConductDelivery: Value(deliveryMan1),
          whoOther: Value(dOther),
          typeOfDelivery: Value(dtype1),
          compDuringDelivery: comp1.isNotEmpty ? Value(comp1) : Value.absent(),
          otherComp: Value(compOther),
          maternalDeath: Value(mstate1),
          probableCause: Value(deathCause1),
          otherCause: const Value(''),
          deliveryOutcomes: Value(int.parse(totalBirth)),
          liveBirth: Value(int.parse(liveBirth)),
          stillBirth: Value(int.parse(stillBirth.isEmpty ? '0' : stillBirth)),
          dateDischarge: Value(strDischarge),
          dischargeTime: Value(dischargeTime1),
          jsy: Value(jsy1),
          paymentDate: Value(jsyPayment),
          chequeNo: Value(int.parse(chequeNo)),
          // deliveryLoc: Value(deliveryLoc1),
          healthSubFacilityCode: Value(healthSubFacilityCode),
        ),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error in insertDelivery: $e');
      }
      return 0;
    }
  }

  Future<int> getMotherRowRecords(String rchId, String caseNo) async {
    try {
      final result = await customSelect(
        'SELECT COUNT(row_id) as count FROM preg_reg WHERE mcts_id = :rchId AND case_no = :caseNo ORDER BY row_id ASC LIMIT 1',
        variables: [Variable<String>(rchId), Variable<String>(caseNo)],
        readsFrom: {pregReg}, // pregReg is your Drift table
      ).getSingleOrNull();

      if (result != null) {
        return result.read<int>('count');
      } else {
        return 0;
      }
    } catch (e) {
      print('Error in getMotherRowRecords: $e');
      return 0;
    }
  }

  Future<List<String>> getParentDetails(String rchId) async {
    final result = await customSelect(
      'SELECT name, hname, mobile, dob, mstate, ec_no, HBsAg_Test, HBsAg_Date, HBsAg_Result '
      'FROM preg_reg WHERE mcts_id = :rchId LIMIT 1',
      variables: [Variable<String>(rchId)],
      readsFrom: {pregReg}, // pregReg is your Drift table
    ).getSingleOrNull();

    List<String> data = [];

    if (result != null) {
      data.add(result.read<String>('name'));
      data.add(result.read<String>('hname'));
      data.add(result.read<String>('mobile'));
      data.add(result.read<String>('dob'));
      data.add(result.read<String>('mstate'));
      data.add(result.read<String>('ec_no'));
      data.add(result.read<String>('HBsAg_Test'));
      data.add(result.read<String>('HBsAg_Date'));
      data.add(result.read<String>('HBsAg_Result'));
    }

    return data;
  }

  Future<int> insertTwins({
    required String ashaId,
    required String id,
    required String name1,
    required String hname1,
    required String mobile1,
    required String dob,
    required String mstate,
    required String dplace1,
    required String dtype1,
    required String cdate,
    required String liveBirth,
    required int infantNo,
    required String rchId,
    required String religion,
    required String caste,
    required String ecNo,
    required String stateCode,
    required String districtCode,
    required String healthblockCode,
    required String talukaCode,
    required String healthfacilityCode,
    required String healthsubfacilityCode,
    required String healthFacilityType,
    required String anmId,
    required String villageCode,
    required String caseNumber,
    required String financialYear,
    required String motherQRCode,
    required String entryType,
    required String hbsAgTest,
    required String hbsAgDate,
    required String hbsAgResult,
  }) async {
    final maxRowIdQuery = await customSelect(
      'SELECT MAX(row_id) as maxRow FROM preg_reg',
      readsFrom: {pregReg},
    ).getSingleOrNull();

    final rowId = (maxRowIdQuery?.read<int>('maxRow') ?? 0) + 1;

    return await into(pregReg).insert(
      PregRegCompanion(
        rowId: Value(rowId),
        ashaId: Value(int.parse(ashaId)),
        id: Value(int.parse(id)),
        mobile: Value(int.parse(mobile1)),
        hname: Value(hname1),
        name: Value(name1),
        dob: Value(dob),
        mstate: Value(int.parse(mstate)),
        dplace: Value(dplace1),
        dtype: Value(dtype1),
        dstate: Value(1),
        dropOut: Value(0),
        utime: Value(cdate),
        liveBirth: Value(int.parse(liveBirth)),
        infantNo: Value(infantNo),
        mctsId: Value(rchId),
        ecNo: Value(int.parse(ecNo)),
        stateCode: Value(stateCode),
        districtCode: Value(districtCode),
        healthblockCode: Value(healthblockCode),
        healthfacilityCode: Value(healthfacilityCode),
        healthsubfacilityCode: Value(healthsubfacilityCode),
        talukaCode: Value(talukaCode),
        healthFacilityType: Value(healthFacilityType),
        anmId: Value(int.parse(anmId)),
        villageCode: Value(int.parse(villageCode)),
        caseNo: Value(int.parse(caseNumber)),
        whoseMobile: Value(await getWhoseMobile(rchId, caseNumber)),
        bamashah: Value(int.parse(financialYear)),
        qrCode: Value(motherQRCode),
        entryType: Value(entryType),
        exText2: Value(financialYear),
        hbsAgTest: Value(hbsAgTest),
        hbsAgDate: Value(hbsAgDate),
        hbsAgResult: Value(hbsAgResult),
      ),
    );
  }

  Future<String> getWhoseMobile(String rchID, String caseNo) async {
    final result = await customSelect(
      'SELECT whose_mobile FROM preg_reg WHERE mcts_id = :rchID AND case_no = :caseNo',
      variables: [Variable<String>(rchID), Variable<String>(caseNo)],
      readsFrom: {pregReg}, // your Drift table
    ).getSingleOrNull();

    if (result != null) {
      return result.read<String>('whose_mobile');
    }

    return '';
  }

  Future<String> getResumeVillageCodeForInfant(
    List<String> villageCodeList,
  ) async {
    if (villageCodeList.isEmpty) return '';

    // Convert list to comma-separated quoted values for SQL
    final codes = villageCodeList.map((e) => "'$e'").join(',');

    // Custom SQL query similar to your Java code
    final query =
        '''
    SELECT village_code
    FROM village_dets
    WHERE village_code IN ($codes)
      AND infant_count_download_status = 0
    LIMIT 1
  ''';

    final result = await customSelect(
      query,
      readsFrom: {villageDets},
    ).getSingleOrNull();

    if (result == null) return '';

    // Extract the result field
    return result.data['village_code'] as String;
  }

  Future<int> getLoadedCountsForInfant(List<String> villageCodeList) async {
    int count = 0;

    if (villageCodeList.isEmpty) return 0;

    // Convert list to SQL-safe string: '101','102','103'
    final codes = villageCodeList.map((e) => "'$e'").join(',');

    // Equivalent SQL
    final query =
        '''
    SELECT infant_count
    FROM village_dets
    WHERE village_code IN ($codes)
      AND infant_count_download_status = 1
    LIMIT 1
  ''';

    final result = await customSelect(
      query,
      readsFrom: {villageDets},
    ).getSingleOrNull();

    if (result != null) {
      count += result.data['infant_count'] as int;
    }

    return count;
  }

  Future<int> getInfantCountByVillageCode(String villageCode) async {
    final result = await customSelect(
      '''
    SELECT infant_count 
    FROM village_dets 
    WHERE village_code = ?
    ''',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).getSingleOrNull();

    if (result == null) return 0;

    return result.data['infant_count'] as int? ?? 0;
  }

  Future<bool> serverInfant({
    required String registrationNo,
    required String caseNo,
    required String infantNo,
    required String infantId,
    required String infantName,
    required String infantTerm,
    required String babyCriedImmediatelyAtBirth,
    required String resuscitationDone,
    required String anyDefectSeenAtBirth,
    required String genderInfant,
    required String weight,
    required String breastFeeding,
    required String opvDate,
    required String bcgDate,
    required String hepbDate,
    required String vitKDate,
    required String anmId,
    required String ashaId,
    required String injCorticosteriodsGiven,
    required String mobileId,
    required String childMcts,
    required String hbigDate,
  }) async {
    // Step 1: Fetch last infant_count rows
    final infantCount = int.tryParse(infantNo) ?? 1;

    final lastRows =
        await (select(pregReg)
              ..where(
                (t) =>
                    t.mctsId.equals(registrationNo) &
                    t.caseNo.equals(int.parse(caseNo)),
              )
              ..orderBy([(t) => OrderingTerm(expression: t.rowId)])
              ..limit(infantCount))
            .get();

    if (lastRows.isEmpty) return false;

    // Step 2: Get max rowId
    final maxRowId = lastRows
        .map((e) => e.rowId)
        .reduce((a, b) => a > b ? a : b);

    // Step 3: Update that row
    final updated =
        await (update(pregReg)..where(
              (t) =>
                  t.mctsId.equals(registrationNo) &
                  t.caseNo.equals(int.parse(caseNo)) &
                  t.rowId.equals(maxRowId),
            ))
            .write(
              PregRegCompanion(
                cname: Value(infantName),
                csex: Value(genderInfant),
                cweight: Value(int.parse(weight)),
                opv0: Value(opvDate),
                bcg0: Value(bcgDate),
                hepb0: Value(hepbDate),
                vitk: Value(vitKDate),
                crchId: Value(int.parse(infantId)),
                infantNo: Value(int.parse(infantNo)),
                childMcts: Value(int.parse(childMcts)),
                hbig: Value(hbigDate),
              ),
            );

    return updated > 0;
  }

  Future<String> getResumeVillageCodeForPnc(
    List<String> villageCodeList,
  ) async {
    for (final code in villageCodeList) {
      final result = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND pnc_count_download_status = 0',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();

      if (result.isNotEmpty) {
        // Return first matching village_code
        return result.first.read<String>('village_code');
      }
    }
    return ''; // No match found
  }

  Future<int> getLoadedCountsForPnc(List<String> villageCodeList) async {
    int count = 0;

    for (final code in villageCodeList) {
      final result = await customSelect(
        'SELECT pnc_count FROM village_dets '
        'WHERE village_code = ? AND pnc_count_download_status = 1',
        variables: [Variable.withString(code)],
        readsFrom: {villageDets},
      ).get();

      if (result.isNotEmpty) {
        final pncCount = result.first.read<int>('pnc_count');
        count += pncCount;
        break; // stop at first match like in Java
      }
    }

    return count;
  }

  Future<int> getPncCountByVillageCode(String villageCode) async {
    final result = await customSelect(
      'SELECT pnc_count FROM village_dets WHERE village_code = ?',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).get();

    if (result.isNotEmpty) {
      return result.first.read<int>('pnc_count');
    } else {
      return 0;
    }
  }

  Future<bool> isMotherPncVisitExist(String id, String pncPeriod) async {
    bool isPncVisitExist = false;

    // Same as: String sql = "select * from mother_pnc where pnc_period='...' and mobile_id='...'";
    final sql =
        "SELECT * FROM mother_pnc WHERE pnc_period = '$pncPeriod' AND mobile_id = '$id'";

    // Execute query using customSelect (like db.rawQuery)
    final result = await customSelect(sql).get();

    // Same logic as: if (c != null && c.getCount() > 0)
    if (result.isNotEmpty) {
      isPncVisitExist = true;
    }

    // return ispncvisitexist;
    return isPncVisitExist;
  }

  Future<int> updateInsertPnc({
    required String ashaId,
    required String mobileId,
    required String villageCode,
    required String anmId,
    required String rchId,
    required String strDob,
    required String pnc,
    required String pncVisit,
    required String pncDate1,
    required String ifa,
    required String ppc1,
    required String ppcOther,
    required String dangerSign1,
    required String signOther,
    required String refer1,
    required String referOther,
    required String motherDeath,
    required String deathDate1,
    required String deathCause1,
    required String placeDeath1,
    required String remark,
  }) async {
    bool isExist = false;

    // Check if record exists
    final result = await customSelect(
      "SELECT * FROM mother_pnc WHERE rch_id = '$rchId' AND pnc_visit = '$pncVisit'",
    ).get();

    if (result.isNotEmpty) {
      isExist = true;
    }

    // Prepare values
    final values = {
      'asha_id': ashaId,
      'mobile_id': mobileId,
      'rch_id': rchId,
      'village_id': villageCode,
      'anm_id': anmId,
      'pnc_period': pnc,
      'pnc_visit': pncVisit,
      'pnc_date': pncDate1,
      'ifa': ifa,
      'ppc': ppc1,
      'ppc_other': ppcOther,
      'danger_sign': dangerSign1,
      'other_danger_sign': signOther,
      'refferal_facility': refer1,
      'place_name': referOther,
      'mother_death': motherDeath,
      'date_of_death': deathDate1,
      'probable_cause': deathCause1,
      'place_of_death': placeDeath1,
      'remaks': remark,
    };

    if (isExist) {
      // Update record
      return await customUpdate(
        "UPDATE mother_pnc SET "
        "asha_id = '${values['asha_id']}', "
        "mobile_id = '${values['mobile_id']}', "
        "village_id = '${values['village_id']}', "
        "anm_id = '${values['anm_id']}', "
        "pnc_period = '${values['pnc_period']}', "
        "pnc_date = '${values['pnc_date']}', "
        "ifa = '${values['ifa']}', "
        "ppc = '${values['ppc']}', "
        "ppc_other = '${values['ppc_other']}', "
        "danger_sign = '${values['danger_sign']}', "
        "other_danger_sign = '${values['other_danger_sign']}', "
        "refferal_facility = '${values['refferal_facility']}', "
        "place_name = '${values['place_name']}', "
        "mother_death = '${values['mother_death']}', "
        "date_of_death = '${values['date_of_death']}', "
        "probable_cause = '${values['probable_cause']}', "
        "place_of_death = '${values['place_of_death']}', "
        "remaks = '${values['remaks']}' "
        "WHERE rch_id = '$rchId' AND pnc_visit = '$pncVisit'",
      );
    } else {
      // Insert record
      return await into(motherPnc).insert(
        MotherPncCompanion(
          ashaId: Value(int.parse(ashaId)),
          mobileId: Value(int.parse(mobileId)),
          rchId: Value(int.parse(rchId)),
          villageId: Value(villageCode),
          anmId: Value(anmId),
          pncPeriod: Value(pnc),
          pncVisit: Value(int.parse(pncVisit)),
          pncDate: Value(pncDate1),
          ifa: Value(int.parse(ifa)),
          ppc: Value(ppc1),
          ppcOther: Value(ppcOther),
          dangerSign: Value(dangerSign1),
          otherDangerSign: Value(signOther),
          referralFacility: Value(refer1),
          placeName: Value(referOther),
          motherDeath: Value(motherDeath),
          dateOfDeath: Value(deathDate1),
          probableCause: Value(deathCause1),
          placeOfDeath: Value(placeDeath1),
          remarks: Value(remark),
        ),
      );
    }
  }

  Future<int> getPncVisitCount(String mobileId) async {
    int pncVisitNumber = 0;

    // Execute custom select query
    final result = await customSelect(
      'SELECT COUNT(mobile_id) as count FROM mother_pnc WHERE mobile_id = ?',
      variables: [Variable<String>(mobileId)],
    ).get();

    // If result exists, extract the count
    if (result.isNotEmpty) {
      pncVisitNumber = result.first.data['count'] as int;
    }

    return pncVisitNumber;
  }

  Future<bool> serverPNC({
    required String registrationNo,
    required String caseNo,
    required String pncDate,
    required String pncNo,
    required String motherDeath,
  }) async {
    // 1. Custom SELECT (like your rawQuery)
    final query = select(pregReg)
      ..where((tbl) => tbl.mctsId.equals(registrationNo));

    final record = await query.getSingleOrNull();

    // 2. Prepare update
    final companion = PregRegCompanion(
      mctsId: Value(registrationNo),
      caseNo: Value(int.parse(caseNo)),
      pnc1Date: Value(pncDate),
      dstate: Value(1),
      dropOut: Value(0),
      pncCheckup: Value(int.parse(pncNo)),
      mstate: (record?.mstate != "true")
          ? Value(int.parse(motherDeath))
          : Value.absent(),
    );

    // 3. Custom UPDATE with WHERE clause
    final rowsUpdated =
        await (update(pregReg)..where(
              (tbl) =>
                  tbl.mctsId.equals(registrationNo) &
                  tbl.caseNo.equals(int.parse(caseNo)),
            ))
            .write(companion);

    return rowsUpdated > 0;
  }

  Future<bool> infantCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final updatedRows =
        await (update(
          villageDets,
        )..where((t) => t.villageCode.equals(villageCode))).write(
          VillageDetsCompanion(
            infantCountDownloadStatus: Value(downloadStatus),
          ),
        );

    return updatedRows > 0;
  }

  Future<bool> pncCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final companion = VillageDetsCompanion(
      pncCountDownloadStatus: Value(downloadStatus),
    );

    final rowsUpdated = await (update(
      villageDets,
    )..where((tbl) => tbl.villageCode.equals(villageCode))).write(companion);

    return rowsUpdated > 0;
  }

  Future<String> getResumeVillageCodeForInfantPnc(
    List<String> villageCodeList,
  ) async {
    for (final villageCode in villageCodeList) {
      final rows = await customSelect(
        '''
      SELECT village_code 
      FROM village_dets 
      WHERE village_code = ? 
        AND infant_pnc_count_download_status = 0
      ''',
        variables: [Variable(villageCode)],
        readsFrom: {villageDets},
      ).get(); // always returns list

      if (rows.isNotEmpty) {
        return rows.first.data['village_code'] as String;
      }
    }

    return ""; // no match found
  }

  Future<int> getLoadedCountsForInfantPnc(List<String> villageCodeList) async {
    int count = 0;

    for (final villageCode in villageCodeList) {
      final result = await customSelect(
        'SELECT infant_pnc_count FROM village_dets '
        'WHERE village_code = ? AND infant_pnc_count_download_status = 1 '
        'LIMIT 1',
        variables: [Variable(villageCode)],
        readsFrom: {villageDets},
      ).getSingleOrNull();

      if (result != null) {
        count = result.data['infant_pnc_count'] as int;
        break;
      }
    }

    return count;
  }

  Future<int> getInfantPncCountByVillageCode(String villageCode) async {
    final rows = await customSelect(
      'SELECT infant_pnc_count FROM village_dets WHERE village_code = ? LIMIT 1',
      variables: [Variable(villageCode)],
      readsFrom: {villageDets},
    ).get();

    if (rows.isEmpty) return 0;

    final val = rows.first.data['infant_pnc_count'];
    return (val is int) ? val : int.tryParse(val.toString()) ?? 0;
  }

  Future<bool> serverChildPnc({
    required String infantRegistration,
    required String infantDeath,
    required String pncNo,
  }) async {
    // final db = this; // Your Drift database instance

    // 1. Fetch cstate for the infant
    final queryResult = await (select(
      pregReg,
    )..where((tbl) => tbl.crchId.equals(int.parse(infantRegistration)))).get();

    String cstate = "";

    if (queryResult.isNotEmpty) {
      for (final row in queryResult) {
        cstate = row.cstate.toString();
        if (cstate.toLowerCase() == "true") {
          break;
        }
      }
    }

    // 2. Determine value to put in cstate
    String cstateValue;
    if (cstate.isNotEmpty) {
      if (cstate.toLowerCase() == "true") {
        cstateValue = cstate;
      } else {
        cstateValue = infantDeath.toLowerCase() == "true"
            ? infantDeath.toUpperCase()
            : infantDeath;
      }
    } else {
      cstateValue = infantDeath.toLowerCase() == "true"
          ? infantDeath.toUpperCase()
          : infantDeath;
    }

    // 3. Perform update
    final rowsUpdated =
        await (update(
              pregReg,
            )..where((tbl) => tbl.crchId.equals(int.parse(infantRegistration))))
            .write(
              PregRegCompanion(
                cstate: Value(int.parse(cstateValue)),
                dstate: Value(1),
                dropOut: Value(0),
                exText1: Value(pncNo),
              ),
            );

    return rowsUpdated > 0;
  }

  Future<int> updateInsertPncInfant({
    required String ashaId,
    required String mobileId,
    required String villageCode,
    required String anmId,
    required String rchId,
    required String childRchId,
    required String pnc,
    required String pncVisit,
    required String pncDate1,
    required String bWeight,
    required String dangerSign1,
    required String signOther,
    required String refer1,
    required String referOther,
    required String infantDeath2,
    required String deathDate1,
    required String deathCause1,
    required String deathCOther,
    required String placeDeath1,
    required String remark,
    required String infantNo,
  }) async {
    // 1. Check if record exists
    final existing =
        await (select(infantPnc)..where(
              (tbl) =>
                  tbl.crchId.equals(int.parse(childRchId)) &
                  tbl.pncVisit.equals(int.parse(pncVisit)),
            ))
            .get();

    final companion = InfantPncCompanion(
      ashaId: Value(int.parse(ashaId)),
      mobileId: Value(int.parse(mobileId)),
      villageId: Value(villageCode),
      anmId: Value(anmId),
      rchId: Value(int.parse(rchId)),
      crchId: Value(int.parse(childRchId)),
      pncPeriod: Value(pnc),
      pncVisit: Value(int.parse(pncVisit)),
      pncDate: Value(pncDate1),
      weightInfant: Value(bWeight),
      dangerSign: Value(dangerSign1),
      otherDangerSign: Value(signOther),
      referralFacility: Value(refer1),
      placeName: Value(referOther),
      infantDeath: Value(infantDeath2),
      dateOfDeath: Value(deathDate1),
      probableCause: Value(deathCause1),
      otherReason: Value(deathCOther),
      placeDeath: Value(placeDeath1),
      remarks: Value(remark),
      infantNo: Value(int.parse(infantNo)),
    );

    // 2. Update if exists
    if (existing.isNotEmpty) {
      return (update(infantPnc)..where(
            (tbl) =>
                tbl.crchId.equals(int.parse(childRchId)) &
                tbl.pncVisit.equals(int.parse(pncVisit)),
          ))
          .write(companion);
    }

    // 3. Else insert new row
    return into(infantPnc).insert(companion);
  }

  Future<bool> infantPncCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    final result = await customUpdate(
      'UPDATE village_dets '
      'SET infant_pnc_count_download_status = ? '
      'WHERE village_code = ?',
      variables: [Variable<int>(downloadStatus), Variable<String>(villageCode)],
      updates: {villageDets},
    );
    return result > 0;
  }

  Future<void> insertHealthIdFTDData({
    required String name,
    required String gender,
    required String healthIdNumber,
    required String dob,
    required String stateCode,
    required String districtCode,
    required String healthId,
    required String mobileNo,
    required String createdExisting,
    required String registrationNo,
    required String rchId,
    required String mobileId,
    required String consentDate,
    required String createdOn,
    required String nameMatchScore,
    required String internalId,
    required String linkStatus,
    required String linkMessage,
    required String isConsentGiven,
    required String nameAsRch,
    required String addressAsRch,
    required String dobAsRch,
    required String stateCodeRch,
    required String districtCodeRch,
    required String healthblockCodeRch,
    required String healthfacilityCodeRch,
    required String healthsubfacilityCodeRch,
    required String villageCodeRch,
  }) async {
    try {
      await into(tNdhmservice).insert(
        TNdhmserviceCompanion.insert(
          name: Value(name),
          gender: Value(gender),
          healthIdNumber: Value(healthIdNumber),
          dob: Value(dob),
          stateCode: Value(stateCode),
          districtCode: Value(districtCode),
          healthId: Value(healthId),
          mobileNo: Value(mobileNo),
          createdExisting: Value(createdExisting),
          registrationNo: Value(registrationNo),
          rchId: Value(rchId),
          mobileId: Value(int.parse(mobileId)),
          consentDate: Value(consentDate),
          createdOn: Value(createdOn),
          nameMatchScore: Value(nameMatchScore),
          internalId: Value(internalId),
          linkStatus: Value(int.parse(linkStatus)),
          linkMessage: Value(linkMessage),
          isConsentGiven: Value(isConsentGiven),
          nameAsRCH: Value(nameAsRch),
          addressAsRCH: Value(addressAsRch),
          dobAsRCH: Value(dobAsRch),
          stateCodeRCH: Value(int.parse(stateCodeRch)),
          districtCodeRCH: Value(int.parse(districtCodeRch)),
          healthBlockCodeRCH: Value(int.parse(healthblockCodeRch)),
          healthFacilityCodeRCH: Value(int.parse(healthfacilityCodeRch)),
          healthSubFacilityCodeRCH: Value(int.parse(healthsubfacilityCodeRch)),
          villageCodeRCH: Value(int.parse(villageCodeRch)),
        ),
      );
    } catch (e, stack) {
      if (kDebugMode) {
        print('Error inserting into t_ndhmservice: $e\n$stack');
      }
    }
  }

  Future<bool> abhaCountStatusUpdate(
    String villageCode,
    int downloadStatus,
  ) async {
    try {
      final rowsUpdated =
          await (update(
            villageDets,
          )..where((tbl) => tbl.villageCode.equals(villageCode))).write(
            VillageDetsCompanion(
              abhaCountDownloadStatus: Value(downloadStatus),
            ),
          );

      return rowsUpdated > 0;
    } catch (e, stack) {
      if (kDebugMode) {
        print('Error in abhaCountStatusUpdate: $e\n$stack');
      }
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getMaternalDeathList() async {
    try {
      final query = customSelect(
        '''
      SELECT p.sent, e.* 
      FROM preg_reg e
      LEFT OUTER JOIN pend_web_nic p 
      ON e.mcts_id = p.rch_id
      WHERE e.mstate = 'true' OR e.mstate = '1'
      GROUP BY e.mcts_id
      ''',
        readsFrom: {pregReg, pendWebNic}, // optional, tables involved
      );

      final result = await query.get();

      // Convert to list of maps like Cursor in Java
      return result.map((row) => row.data).toList();
    } catch (e, stack) {
      if (kDebugMode) {
        print('Error in getMaternalDeathList: $e\n$stack');
      }
      return [];
    }
  }

  Future<List<QueryRow>> getMaternalDeathList1() async {
    try {
      final result = await customSelect('''
      SELECT p.sent, e.*
      FROM preg_reg e
      LEFT OUTER JOIN pend_web_nic p ON e.mcts_id = p.rch_id
      WHERE (e.mstate = 'true' OR e.mstate = '1')
      GROUP BY e.mcts_id
      ''').get();
      return result;
    } catch (e) {
      if (kDebugMode) {
        print('Error in getMaternalDeathList: $e');
      }
      return [];
    }
  }

  Future<bool> eCMaternalDeathStatus(String rchId) async {
    try {
      final rowsUpdated =
          await (update(ecs)
                ..where((tbl) => tbl.rchId.equals(int.parse(rchId))))
              .write(EcsCompanion(exText5: Value("0"), pregnant: Value("S")));

      return rowsUpdated > 0;
    } catch (e, stack) {
      if (kDebugMode) {
        print('Error in ECMaternalDeathStatus: $e\n$stack');
      }
      return false;
    }
  }

  Future<bool> deleteTotalCount() async {
    try {
      final rowsDeleted = await delete(totalCount).go();
      return rowsDeleted > 0;
    } catch (e, stack) {
      if (kDebugMode) {
        print('Error in deleteTotalCount: $e\n$stack');
      }
      return false;
    }
  }

  Future<bool> updatePregChildQR(String crchId, String cQrCode) async {
    if (cQrCode.isEmpty) return false;

    final updated =
        await (update(pregReg)
              ..where((t) => t.crchId.equals(int.parse(crchId))))
            .write(PregRegCompanion(cQrCode: Value(cQrCode)));

    return updated > 0;
  }

  Future<String> getInfantNoIfNeeded(
    String infantNo,
    String registrationNo,
  ) async {
    if (infantNo.isNotEmpty && infantNo == "0") {
      final query =
          await (select(infantDetails)
                ..where((tbl) => tbl.crchId.equals(int.parse(registrationNo))))
              .getSingleOrNull();

      if (query != null) {
        return query.infantNo.toString();
      }
    }
    return infantNo;
  }

  Future<bool> serverBirthReg({
    required String sNo,
    required String stateCode,
    required String districtCode,
    required String ruralUrban,
    required String healthBlockCode,
    required String talukaCode,
    required String healthFacilityType,
    required String healthFacilityCode,
    required String healthSubFacilityCode,
    required String villageCode,
    required String registrationNo,
    required String financialYr,
    required String financialYear,
    required String registerSrNo,
    required String registrationDate,
    required String nameChild,
    required String gender,
    required String motherRegNo,
    required String motherIdNo,
    required String idNo,
    required String nameMother,
    required String mobileNo,
    required String address,
    required String religionCode,
    required String caste,
    required String anmId,
    required String ashaId,
    required String nameFather,
    required String mobileRelatesTo,
    required String weight,
    required String mobileId,
    required String childAadharNo,
    required String birthCertificateNo,
    required String birthDate,
    required String birthPlace,
    required String createdOn,
    required String deleteMother,
    required String hbigDate,
  }) async {
    // Equivalent logic from Java code
    String childRegEligibility = sNo.isEmpty ? "0" : "1";

    // Determine cstate based on delete_mother
    String? cState = (deleteMother.toLowerCase() == "1") ? "2" : null;

    // Build SQL update query
    final rowsUpdated = await customUpdate(
      '''
    UPDATE preg_reg SET
      asha_id = ?,
      mobile = ?,
      name = ?,
      hname = ?,
      dob = ?,
      Imnci_date = ?,
      cname = ?,
      istate = 1,
      drop_out = 0,
      bamashah = ?,
      utime = ?,
      csex = ?,
      state_code = ?,
      district_code = ?,
      healthblock_code = ?,
      HealthFacility_Type = ?,
      healthfacility_code = ?,
      healthsubfacility_code = ?,
      village_code = ?,
      taluka_code = ?,
      anm_id = ?,
      child_reg = ?,
      cstate = COALESCE(?, cstate),
      is_deleted = ?,
      HBIG = ?
    WHERE crch_id = ?
    ''',
      variables: [
        Variable.withString(ashaId),
        Variable.withString(mobileNo),
        Variable.withString(nameMother),
        Variable.withString(nameFather),
        Variable.withString(birthDate),
        Variable.withString(birthDate),
        Variable.withString(nameChild),
        Variable.withString(financialYr),
        Variable.withString(createdOn),
        Variable.withString(gender),
        Variable.withString(stateCode),
        Variable.withString(districtCode),
        Variable.withString(healthBlockCode),
        Variable.withString(healthFacilityType),
        Variable.withString(healthFacilityCode),
        Variable.withString(healthSubFacilityCode),
        Variable.withString(villageCode),
        Variable.withString(talukaCode),
        Variable.withString(anmId),
        Variable.withString(childRegEligibility),
        Variable.withString(cState ?? ''),
        Variable.withString(deleteMother),
        Variable.withString(hbigDate),
        Variable.withString(registrationNo),
      ],
      updates: {pregReg}, // Drift table reference
    );

    return rowsUpdated > 0;
  }

  Future<int> insertBirthReg({
    required String? sNo,
    required String stateCode,
    required String districtCode,
    required String ruralUrban,
    required String healthBlockCode,
    required String talukaCode,
    required String healthFacilityType,
    required String healthFaciltyCode,
    required String healthSubFacilityCode,
    required String villageCode,
    required String registrationNo,
    required String financialYr,
    required String registerSrno,
    required String registrationDate,
    required String nameChild,
    required String gender,
    required String motherRegNo,
    required String motherIdNo,
    required String idNo,
    required String nameMother,
    required String mobileNo,
    required String address,
    required String religionCode,
    required String caste,
    required String anmId,
    required String ashaId,
    required String nameFather,
    required String mobileRelatesTo,
    required String weight,
    required String mobileId,
    required String childAadharNo,
    required String birthCertificateNo,
    required String birthDate,
    required String birthPlace,
    required String createdOn,
    required String id_,
    required String deleteMother,
    required String entryType,
    required String caseNo,
    required String hbigDate,
  }) async {
    final motherExists = await checkMotherRCHID(registrationNo);

    final String childRegEligibility = (sNo == null || sNo.isEmpty) ? "0" : "1";

    return await into(pregReg).insert(
      PregRegCompanion(
        rowId: Value(await getMaxRowIdPregReg()),
        ashaId: Value(int.parse(ashaId)),
        id: Value(int.parse(id_)),
        mobile: Value(int.parse(mobileNo)),
        name: Value(nameMother),
        hname: Value(nameFather),
        dob: Value(birthDate),
        imnciDate: Value(birthDate),
        cname: Value(nameChild),
        childMcts: Value(int.parse('${registrationNo}0')),
        istate: Value(1),
        dropOut: Value(0),
        mctsId: (!motherExists && motherRegNo != "0")
            ? Value(motherRegNo)
            : const Value.absent(),
        crchId: Value(int.parse(registrationNo)),
        utime: Value(createdOn),
        csex: Value(gender),
        stateCode: Value(stateCode),
        districtCode: Value(districtCode),
        healthblockCode: Value(healthBlockCode),
        healthFacilityType: Value(healthFacilityType),
        healthfacilityCode: Value(healthFaciltyCode),
        healthsubfacilityCode: Value(healthSubFacilityCode),
        villageCode: Value(int.parse(villageCode)),
        talukaCode: Value(talukaCode),
        anmId: Value(int.parse(anmId)),
        bamashah: Value(int.parse(financialYr)),
        deletedFromServer: (deleteMother == "1")
            ? const Value("1")
            : const Value.absent(),
        entryType: Value(entryType),
        caseNo: Value(int.parse(caseNo)),
        childReg: Value(int.parse(childRegEligibility)),
        hbig: Value(hbigDate),
      ),
    );
  }

  Future<bool> checkMotherRCHID(String crchId) async {
    final result = await customSelect(
      'SELECT COUNT(*) as cnt FROM preg_table WHERE crch_id = ? AND mcts_id IS NOT NULL',
      variables: [Variable<String>(crchId)],
      readsFrom: {pregReg},
    ).getSingle();

    final count = result.data['cnt'] as int? ?? 0;
    return count > 0;
  }

  Future<List<QueryRow>> getRecordPregRegToUpdateStatus() async {
    try {
      final result = await customSelect(
        'SELECT * FROM preg_reg WHERE edd <> ""',
      ).get();
      return result;
    } catch (e) {
      if (kDebugMode) {
        print('Error in getRecordPregRegToUpdateStatus: $e');
      }
      return [];
    }
  }

  Future<bool> pregRegtatus1(String rchId, String caseNo) async {
    try {
      final updated = await customUpdate(
        'UPDATE ecs SET pregRegtatus = 1 WHERE rch_id = ? AND case_no = ?',
        variables: [Variable.withString(rchId), Variable.withString(caseNo)],
      );
      return updated > 0;
    } catch (e) {
      if (kDebugMode) {
        print('Error in pregRegtatus1: $e');
      }
      return false;
    }
  }

  Future<void> updatepregRegStatus() async {
    try {
      final c = await getRecordPregRegToUpdateStatus();

      for (final row in c) {
        final rchId = row.data['mcts_id'] as String;
        final caseNo = row.data['case_no'] as String;
        await pregRegtatus1(rchId, caseNo);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error in updatepregRegStatus: $e');
      }
    }
  }

  Future<int> getLoadedCountsForChildReg(List<String> villageCodeList) async {
    if (villageCodeList.isEmpty) return 0;

    final placeholders = List.filled(villageCodeList.length, '?').join(',');
    final result = await customSelect(
      'SELECT child_registration_count FROM village_dets '
      'WHERE village_code IN ($placeholders) AND child_reg_count_download_status = 1 '
      'LIMIT 1',
      variables: villageCodeList.map((e) => Variable.withString(e)).toList(),
      readsFrom: {villageDets},
    ).getSingleOrNull();

    return (result?.data['child_registration_count'] as int?) ?? 0;
  }

  Future<int> getChildRegCountByVillageCode(String villageCode) async {
    final result = await customSelect(
      'SELECT child_registration_count FROM village_dets WHERE village_code = ? LIMIT 1',
      variables: [Variable.withString(villageCode)],
      readsFrom: {villageDets},
    ).getSingleOrNull();

    if (result != null) {
      return result.data['child_registration_count'] as int;
    } else {
      return 0;
    }
  }

  Future<String> getResumeVillageCodeForChildReg(
    List<String> villageCodeList,
  ) async {
    for (final villageCode in villageCodeList) {
      final result = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND child_reg_count_download_status = 0 LIMIT 1',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets},
      ).getSingleOrNull();

      if (result != null) {
        return result.data['village_code'] as String;
      }
    }
    return '';
  }

  Future<String> getResumeVillageCodeForVaccination(
    List<String> villageCodeList,
  ) async {
    String? resumeVillageCode;

    for (final villageCode in villageCodeList) {
      // Use parameterized query to prevent SQL injection
      final result = await customSelect(
        'SELECT village_code FROM village_dets '
        'WHERE village_code = ? AND vaccination_count_download_status = 0 '
        'LIMIT 1',
        variables: [Variable.withString(villageCode)],
        readsFrom: {villageDets},
      ).getSingleOrNull();

      if (result != null) {
        resumeVillageCode = result.data['village_code'] as String;
        break;
      }
    }

    return resumeVillageCode ?? '';
  }

  Future<int> getLoadedCountsForVaccination(
    List<String> villageCodeList,
  ) async {
    int count = 0;

    for (final code in villageCodeList) {
      final result = await customSelect(
        'SELECT vaccination_count FROM village_dets '
        'WHERE village_code = ? AND vaccination_count_download_status = 1 LIMIT 1',
        variables: [Variable<String>(code)],
        readsFrom: {villageDets},
      ).get();

      if (result.isNotEmpty) {
        final vaccinationCount = result.first.data['vaccination_count'] as int;
        count += vaccinationCount;
        break; // same as Java "break"
      }
    }

    return count;
  }

  Future<int> getVaccinationCountByVillageCode(String villageCode) async {
    final result = await customSelect(
      'SELECT vaccination_count FROM village_dets WHERE village_code = ? LIMIT 1',
      variables: [Variable<String>(villageCode)],
      readsFrom: {villageDets},
    ).get();

    if (result.isNotEmpty) {
      return result.first.data['vaccination_count'] as int;
    } else {
      return 0;
    }
  }

  Future<List<String>> getChildIdNew(String registrationNo) async {
    // Run the raw SQL query with a parameter
    final result = await customSelect(
      'SELECT _id, case_no, ec_no, infant_no FROM preg_reg WHERE crch_id = ?',
      variables: [Variable.withString(registrationNo)],
      readsFrom: {
        pregReg,
      }, // optional: table reference if you have a Table named pregReg
    ).get();

    final recordsList = <String>[];

    if (result.isNotEmpty) {
      final row = result.first.data;

      final caseNo = row['case_no']?.toString() ?? '';
      final id = row['_id']?.toString() ?? '';
      final infantNo = row['infant_no']?.toString() ?? '';

      recordsList.add(caseNo);
      recordsList.add(id);
      recordsList.add(infantNo);
    }

    return recordsList;
  }

  Future<int> insertImnciUpdate({
    required String ashaId,
    required String mobileId,
    required String aefiResult,
    required String seriousReason,
    required String vaccineName,
    required String vaccineBatch,
    required String vaccineExpDate,
    required String vaccineManu,
    required String clouserReason,
    required String deathOfDeath,
    required String probableCause,
    required String infantNo,
    required String anmId,
    required String rchId,
    required String crchId,
    required String immuCode,
    required String immuDate,
    required String fullyImmunized,
  }) async {
    final companion = ChildTrackingCompanion.insert(
      ashaId: Value(int.parse(ashaId)),
      mobileId: Value(int.parse(mobileId)),
      aefiResult: Value(aefiResult),
      seriousReason: Value(seriousReason),
      vaccineName: Value(vaccineName),
      vaccineBatch: Value(vaccineBatch),
      vaccineExpDate: Value(vaccineExpDate),
      vaccineManu: Value(vaccineManu),
      clouserReason: Value(clouserReason),
      deathOfDeath: Value(deathOfDeath),
      probableCause: Value(probableCause),
      infantNo: Value(int.parse(infantNo)),
      anmId: Value(int.parse(anmId)),
      rchId: Value(int.parse(rchId)),
      crchId: Value(int.parse(crchId)),
      immuCode: Value(int.parse(immuCode)),
      immuDate: Value(immuDate),
      fullyImmunized: Value(fullyImmunized),
    );

    return await into(childTracking).insert(companion);
  }

  Future<List<Map<String, dynamic>>> getCaseCloserDetailsNew1() async {
    final result = await customSelect(
      'SELECT clouser_reason, immu_code, crch_id FROM child_tracking WHERE clouser_reason = ?',
      variables: [Variable.withString('1')],
      readsFrom: {childTracking},
    ).get();

    return result
        .map(
          (row) => {
            'clouser_reason': row.data['clouser_reason'],
            'immu_code': row.data['immu_code'],
            'crch_id': row.data['crch_id'],
          },
        )
        .toList();
  }

  Future<void> childTrackingCstateUpdate(String rchId) async {
    await (update(
      childTracking,
    )..where((tbl) => tbl.crchId.equals(int.parse(rchId)))).write(
      ChildTrackingCompanion(
        clouserReason: const Value('updated'), // example update
      ),
    );
  }

  // Future<void> childTrackingCstateUpdate(String rchId) async {
  //   await (update(childTracking)..where((tbl) => tbl.crchId.equals(int.parse(rchId))))
  //       .write(const ChildTrackingCompanion(status: Value('updated')));
  // }

  Future<bool> vaccinationCountStatusUpdateCustom(
    String villageCode,
    int downloadStatus,
  ) async {
    final result = await customUpdate(
      'UPDATE village_dets SET vaccination_count_download_status = ? WHERE village_code = ?',
      variables: [
        Variable.withInt(downloadStatus),
        Variable.withString(villageCode),
      ],
      updates: {villageDets}, // tells Drift which table was modified
    );

    return result > 0;
  }

  Future<int> insertEcTracking(EcTrackingCompanion entry) =>
      into(ecTracking).insert(entry);

  Future<int> insertOrUpdateEcsTrackingService({
    required String ecNo,
    required String rchId,
    required String caseNo,
    required String mobileId,
    required String visitDate,
    required String pregnant,
    required String pregnancyTest,
    required String method,
    required String otherMethod,
    required String visitNo,
    required String ashaId,
    required String anmId,
    required String villageId,
    required String pregTestResult,
    required String methodRecdDate,
  }) async {
    debugPrint("visitDate: $visitDate");
    debugPrint("methodRecdDate: $methodRecdDate");

    // Check if record exists
    final existing =
        await (select(ecTracking)..where(
              (tbl) =>
                  tbl.rchId.equals(int.parse(rchId)) &
                  tbl.caseNo.equals(int.parse(caseNo)) &
                  tbl.visitNo.equals(int.parse(visitNo)),
            ))
            .getSingleOrNull();

    final companion = EcTrackingCompanion.insert(
      ecNo: Value(int.parse(ecNo)),
      rchId: Value(int.parse(rchId)),
      caseNo: Value(int.parse(caseNo)),
      mobileId: Value(int.parse(mobileId)),
      visitDate: Value(visitDate),
      pregnant: Value(pregnant),
      pregnantTest: Value(pregnancyTest),
      method: Value(method),
      otherMethod: Value(otherMethod),
      visitNo: Value(int.parse(visitNo)),
      ashaId: Value(ashaId),
      anmId: Value(int.parse(anmId)),
      villageId: Value(villageId),
      pregResult: Value(pregTestResult),
      methodRecdDate: Value(methodRecdDate),
    );

    debugPrint("existing: $existing");

    final ecsCompanion = EcsCompanion.insert(
      surveyDate: Value(visitDate),
      pregnant: Value(pregnant),
      resources: Value(method),
      visitNo: Value(int.parse(visitNo)),
      pregRegStatus: Value(0),
    );
    // into(ecs).insert(ecsCompanion);
    // Updating ecs table from EcTracking Visit
    (update(
      ecs,
    )..where((tbl) => tbl.id.equals(int.parse(mobileId)))).write(ecsCompanion);

    if (existing != null) {
      // UPDATE
      return (update(ecTracking)..where(
            (tbl) =>
                tbl.rchId.equals(int.parse(rchId)) &
                tbl.caseNo.equals(int.parse(caseNo)) &
                tbl.visitNo.equals(int.parse(visitNo)),
          ))
          .write(companion);
    } else {
      // INSERT
      return into(ecTracking).insert(companion);
    }
  }

  Future<int> insertPendWebNic({
    required String msg,
    required int sent,
    required String mobileId,
    required String rchId,
    required String url,
    required String rtype,
    required String stateCode,
    required int caseNo,
    required String? message,
  }) async {
    final now = DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.now());
    String messageStr = message ?? "";

    final companion = PendWebNicCompanion.insert(
      msg: msg,
      sent: Value(sent.toString()),
      mobileId: Value(int.parse(mobileId)),
      url: url,
      rchId: Value(int.parse(rchId)),
      rtype: Value(int.parse(rtype)),
      stateCode: Value(stateCode.toString()),
      pendEx1: Value(now),
      caseNo: Value(caseNo),
      message: Value(message),
    );

    return into(pendWebNic).insert(companion);
  }

  Future<String> getTotalPendingCount() async {
    try {
      final result = await customSelect('''
      SELECT COUNT(*) AS cnt
      FROM pend_web_nic
      WHERE sent = 0 AND rtype != 21
      ''').getSingle();

      return result.read<int>('cnt').toString();
    } catch (e, stackTrace) {

      return '0';
    }
  }
}
