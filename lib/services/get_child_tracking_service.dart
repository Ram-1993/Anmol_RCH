import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/cr_response_pojo.dart';
import '../models/ct_response_pojo.dart';
import '../models/request_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/app_utils.dart';
import '../utils/common_class_db.dart';
import '../utils/common_dialog_box.dart';
import '../utils/set_xml_ftd.dart';
import 'package:easy_localization/easy_localization.dart';

class GetChildTrackingService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetChildTrackingService(this.dioClient, this.db);

  @override
  String get name => 'lb_ma_lct'.tr();
  String get tag => "GET_BY_MODE";

  String? errorMessage;
  String? messageEC;

  List<String> deletedCHBeneficiaryList = [];

  @override
  int innerCount = 0;
  int villageCount = 0;
  int villageCountTemp = 0;
  int currentCount = 0;
  double pageSizeCount = 0.0;

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    try {
      final villageData = await getAllVillageList(db);

      int startIndex = 0;
      String resumeVillageCode = await db.getResumeVillageCodeForVaccination(
        villageData.villageCodes,
      );
      AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);
      startIndex = villageData.villageCodes.indexOf(resumeVillageCode);

      if (startIndex == -1) {
        startIndex = 0;
      } else {
        villageCount = await db.getLoadedCountsForVaccination(
          villageData.villageCodes,
        );
      }
      AppLogger.e('villageCount: $villageCount', tag: name);
      for (int k = startIndex; k < villageData.villageCodes.length; k++) {
        String villageCode = villageData.villageCodes[k];
        AppLogger.e('villageCode: $villageCode', tag: name);
        String villageName = await db.getVillageNameByVillageCode(villageCode);
        AppLogger.e('villageName: $villageName', tag: name);
        if (villageName.isEmpty || villageName == "0") {
          villageName = "MCTS";
        }
        villageCountTemp = await db.getVaccinationCountByVillageCode(
          villageData.villageCodes[k],
        );
        villageCount += await db.getVaccinationCountByVillageCode(
          villageData.villageCodes[k],
        );
        AppLogger.e('villageCount:121 $villageCount', tag: name);

        int pageIndex = AppUtils.ctRecallStatus;

        pageSizeCount = 0.0;

        errorMessage = null;

        final anmId = await MySecurePreferences.readString('AnmId');
        final stateCode = await MySecurePreferences.readString(
          'selectedStateCode',
        );

        final dat = await db.getDistrictCodeAndHealthBlockCode();
        int healthBlockCode = dat['HealthBlockCode'] ?? 0;
        int districtCode = dat['DistrictCode'] ?? 0;
        int talukaCode = dat['talukaCode'] ?? 0;
        int healthFacilityCode = dat['HealthFacilityCode'] ?? 0;
        int healthSubFacilityCode = dat['HealthSubFacilityCode'] ?? 0;
        int healthFacilityType = dat['HealthFacilityType'] ?? 0;

        do {
          pageIndex++;
          try {
            final jsonRequest = getPayloadJson(
              stateCode,
              districtCode.toString(),
              healthBlockCode.toString(),
              talukaCode.toString(),
              villageData.healthFacilityCodes[k].toString(),
              villageData.subCenterCodes[k].toString(),
              villageCode,
              anmId,
              pageIndex.toString(),
              10,
            );

            AppLogger.d('JSON Request:: $jsonRequest', tag: name);

            final String jsonPayload = jsonEncode(jsonRequest);

            final int timeMillis = DateTime.now().millisecondsSinceEpoch;

            final String keel = AESUtil.generateInput(
              timeMillis.toString(),
              jsonPayload,
            );
            final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
            final requestPojo = RequestPojo(keel: keel, deel: deel);

            AppLogger.d('request:: ${requestPojo.toJson()}', tag: name);

            final response = await dioClient.dio.post(
              '${dotenv.env['GET_BY_MODE']}',
              data: requestPojo.toJson(),
            );

            dioClient.dio.options.headers = {
              'Content-Type': 'application/json',
            };

            final decryptedResponse = await AESUtil.decryptAsync(
              response.data['response'],
            );

            if (response.statusCode == 200) {
              if (kDebugMode) {
                try {
                  db.insertServerResponse(
                    url:
                        dotenv.env['API_BASE_URL']! +
                        dotenv.env['GET_BY_MODE']!,
                    envelope: innerCount.toString(),
                    id: '',
                    pwd: '',
                    requestData: requestPojo.toJson().toString(),
                    responseData1: decryptedResponse,
                  );
                } catch (e, stack) {
                  if (kDebugMode) {
                    print('Error parsing Village: $e');
                    print(stack);
                  }
                }
              }

              final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

              final data = CTResponsePojo.fromJson(jsonData);

              AppLogger.e('DATA:anc ${data.data?.childTracking}', tag: name);

              if (data.message?.msg == "Data Found") {
                int totalRecords = int.tryParse(data.result!.totalRecords) ?? 0;
                int totalPageSize = int.tryParse(data.result!.count) ?? 1;
                double pageSize = totalRecords / totalPageSize;
                pageSizeCount = pageSize;
                await db.transaction(() async {
                  for (var reregistration in data.data!.childTracking) {
                    List<String> immuDate = safeSplit(reregistration.immuDate);

                    int caseNo1;
                    String id;
                    String infantNo;

                    final recordsList = await db.getChildIdNew(
                      reregistration.registrationNo,
                    );

                    if (recordsList.isNotEmpty) {
                      caseNo1 = int.parse(recordsList[0]);
                      id = recordsList[1];
                      infantNo = recordsList[2];
                      // You can use caseNo1, _id, ecId here
                    } else {
                      continue; // skip this iteration
                    }

                    try {
                      final delUpdateDate = reregistration.delUpdateDate;
                      if (delUpdateDate.isEmpty || delUpdateDate == 'null') {
                        // 1️⃣ Fully immunized logic
                        String fullyImmunized = reregistration.fullyImmunized;
                        if (fullyImmunized.isEmpty || fullyImmunized == '0') {
                          fullyImmunized = '2';
                        }
                      }
                      // 2️⃣ Insert into local DB (replace with Drift insert)
                      await db.insertImnciUpdate(
                        ashaId: reregistration.ashaId,
                        mobileId: id,
                        aefiResult: reregistration.aefiSerious,
                        seriousReason: reregistration.seriousReason,
                        vaccineName: reregistration.vacName,
                        vaccineBatch: reregistration.vacBatch,
                        vaccineExpDate: reregistration.vacExpDate,
                        vaccineManu: reregistration.vacManuf,
                        clouserReason: reregistration.reasonClosure,
                        deathOfDeath: reregistration.deathDate,
                        probableCause: reregistration.deathReason,
                        infantNo: infantNo,
                        anmId: reregistration.anmId,
                        immuCode: reregistration.immuCode,
                        immuDate: immuDate[0],
                        fullyImmunized: reregistration.fullyImmunized,
                        rchId: '', crchId: '',
                      );
                      int immu = int.tryParse(reregistration.immuCode) ?? 0;
                      String crch = reregistration.registrationNo;
                      String reasonClosure = reregistration.reasonClosure;

                      getImmunizationName(immu);
                      processCaseClosures();
                    } catch (e) {
                      if (kDebugMode) {
                        print('Error processing delivery: $e');
                      }
                    }
                  }
                  currentCount++;
                });
                // check if more pages
              } else {
                // morePages = false;
                errorMessage = data.message?.msg;
                if (errorMessage == "No Data Found") {
                  pageSizeCount = 0; // nothing more to fetch for this village
                } else {
                  throw Exception(errorMessage ?? 'Unexpected server response');
                }
              }
            } else if (response.statusCode == 500 ||
                response.statusCode == 522 ||
                response.statusCode == 525) {
              AppUtils.ctRecallStatus = pageIndex - 1;
              CommonDialogBox.showAlertDialog(
                message: 'Facing connection issue',
              );
              throw Exception('Facing connection issue');
            } else if (response.statusCode == 401) {
              CommonDialogBox.showAlertDialog(
                message: "Session expired. Please login again.",
              );
              AppUtils.ctRecallStatus = pageIndex - 1;
              errorMessage = "401";
              throw Exception("401");
            } else {
              AppUtils.ctRecallStatus = pageIndex - 1;
              // morePages = false;
              errorMessage = "Error ${response.statusCode}";
              throw Exception(errorMessage!);
            }
          } catch (e, stack) {
            AppLogger.d('exception: $e');
            AppLogger.d('stack: $stack');
            AppUtils.ctRecallStatus = pageIndex - 1;
            // morePages = false;
            errorMessage = e.toString().replaceFirst('Exception: ', '');
            try {
              await handleECReg(
                errorECReg: errorMessage,
                messageEC: messageEC,
                hitCount: 1,
              );
            } catch (_) {}
            rethrow; // stop here, never move on to the next page/village
          }
        } while (pageIndex <= pageSizeCount);

        // update DB status if success
        if (errorMessage == null || errorMessage == "No Data Found") {
          AppUtils.ctRecallStatus = 0;
          await db.vaccinationCountStatusUpdateCustom(villageCode, 1);
        } else {
          handleECReg(
            errorECReg: errorMessage,
            messageEC: messageEC,
            hitCount: 1,
          );
        }
      }

      innerCount = 1;
      await onProgress(1);
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);

      rethrow; // fail the step so the coordinator stops and can resume
    }
  }

  Future<void> processCaseClosures() async {
    final recordsList = await db.getCaseCloserDetailsNew1();

    if (recordsList.isNotEmpty) {
      for (final record in recordsList) {
        final rchId = record['crch_id'] as String?;
        if (rchId != null) {
          await db.childTrackingCstateUpdate(rchId);
        }
      }
    }
  }

  Future<void> handleECReg({
    required String? errorECReg,
    required String? messageEC,
    required int hitCount,
    // required BuildContext context,
  }) async {
    if (errorECReg != null && errorECReg == "401") {
      // Case 1: Unauthorized → Refresh token
      // sendTokenRequest(RequestType.getByModeEC);
    } else if (messageEC == null &&
        (errorECReg == null || errorECReg == "No Data Found")) {
      // Case 2: No data found → ECTracking or Token Refresh
      // recordHitCount(hitCount);
    } else {
      // Case 3: Process counts & Set FTD
      stopTimerTask();

      int ecCount = await db.getTotalVillageBasedECCount("");
      int pwCount = await db.getTotalVillageBasedPwCount("");
      int childCount = await db.getTotalVillageBasedChildCount("");

      // String apiEndPoint = GlobalVariable.getNapixUrl() + AppUtils.ftd;

      try {
        // Fetch village details from local DB
        final dat = await db.getDistrictCodeAndHealthBlockCode();
        int stateCode = dat['StateCode'] ?? 0;
        int healthBlockCode = dat['HealthBlockCode'] ?? 0;
        int districtCode = dat['DistrictCode'] ?? 0;
        int talukaCode = dat['talukaCode'] ?? 0;
        String villageCode = dat['VillageCode'].toString();
        int healthFacilityCode = dat['HealthFacilityCode'] ?? 0;
        String healthSubFacilityCode = dat['HealthSubFacilityCode'].toString();
        int mobileNo = dat['ContactNo'] ?? 0;
        int typeId = dat['asha_dets_nic_ex1'] ?? 0;

        await SetXmlFTD(dioClient: dioClient, db: db).execute(
          healthSubFacilityCode: healthSubFacilityCode,
          villageCode: villageCode,
          hitCount: hitCount,
          apiStatusCodeArg: '0',
          apiStatusMessageArg: '',
          mobileNo: mobileNo,
          healthFacilityCode: healthFacilityCode,
          talukaCode: talukaCode,
          districtCode: districtCode,
          healthBlockCode: healthBlockCode,
          stateCode: stateCode,
          typeId: typeId,
        );

        hitCount++;
        recordFtdEndTime();

        // showAlert(
        //   context,
        //   "More Info:\n"
        //       "EC Count: $ecCount\n"
        //       "PW Count: $pwCount\n"
        //       "Child Count: $childCount",
        // );

        messageEC = null;
      } catch (e) {
        debugPrint("Error in FTD flow: $e");
        // }
      }
    }
  }

  String getImmunizationName(int immu) {
    const immuMap = {
      1: "bcg0",
      2: "opv0",
      3: "opv1",
      4: "opv2",
      5: "opv3",
      6: "pbooster1",
      7: "dpt1",
      8: "dpt2",
      9: "dpt3",
      10: "dbooster1",
      11: "dbooster2",
      12: "hepb0",
      13: "hepb1",
      14: "hepb2",
      15: "hepb3",
      16: "pentavelent1",
      17: "pentavalent2",
      18: "pentavalent3",
      19: "khasra",
      20: "khasra2",
      21: "tt10",
      22: "tt16",
      23: "vitamina",
      24: "vitamina2",
      25: "vitamina3",
      26: "vitamina4",
      27: "vitamina5",
      28: "vitamina6",
      29: "vitamina7",
      30: "vitamina8",
      31: "vitamina9",
      33: "mr2",
      35: "rota1",
      36: "vitk",
      37: "rota2",
      38: "rota3",
      39: "ipv1",
      40: "ipv2",
      41: "pcv1",
      42: "pcv2",
      43: "pcv_b",
      44: "mr1",
      45: "ipv3",
    };

    return immuMap[immu] ?? '';
  }

  Future<void> recordHitCount(int hitCount) async {
    debugPrint("Hit count recorded: $hitCount");
  }

  void recordFtdEndTime() {
    debugPrint("FTD End Time recorded");
  }

  void stopTimerTask() {
    debugPrint("Timer stopped");
  }

  Map<String, dynamic> getPayloadJson(
    String stateCode,
    String districtCode,
    String healthblockCode,
    String talukaCode,
    String facilityCode,
    String subfacilityCode,
    String villageCode,
    String anmId,
    String pageIndex,
    int mode, {
    String financialValue = "9999",
    int pageSize = 0,
  }) {
    return {
      "state_code": stateCode,
      "district_code": districtCode,
      "rural_urban": "R",
      "healthblock_code": healthblockCode,
      "taluka_code": talukaCode,
      "health_facility_code": facilityCode,
      "health_sub_facility_code": subfacilityCode,
      "village_code": villageCode,
      "anm_id": anmId,
      "financial_year": mode < 3 ? "0" : financialValue,
      "registration_no": "0",
      "timestamp": "0",
      "source_id": "1",
      "start_date_timestamp": "0",
      "end_date_timestamp": "0",
      "flag": "1",
      "page_Index": pageIndex,
      "page_Size": pageSize,
      "mode": "$mode",
    };
  }

  List<String> safeSplit(String? value) {
    return (value == null || value.isEmpty) ? [''] : value.split('T');
  }

  String formatChildName(String? nameChild, String? infantNo) {
    if (nameChild == null || infantNo == null) return nameChild ?? '';

    // Step 1: Clean up unwanted words
    String childName = nameChild
        .toLowerCase()
        .replaceAll('first', '')
        .replaceAll('second', '')
        .replaceAll('third', '')
        .replaceAll('fourth', '')
        .replaceAll('fifth', '')
        .replaceAll('sixth', '')
        .trim();

    // Step 2: Apply infant number logic
    final i = int.tryParse(infantNo);
    if (i != null && i >= 1) {
      if (childName.isNotEmpty && childName.contains('baby of ')) {
        switch (i) {
          case 1:
            childName = 'First $childName';
            break;
          case 2:
            childName = 'Second $childName';
            break;
          case 3:
            childName = 'Third $childName';
            break;
          case 4:
            childName = 'Fourth $childName';
            break;
          case 5:
            childName = 'Fifth $childName';
            break;
          case 6:
            childName = 'Sixth $childName';
            break;
        }
      }
    }

    return childName;
  }

  @override
  void cancel() {
    // TODO: implement cancel
  }
}
