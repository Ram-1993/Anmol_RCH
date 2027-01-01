import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:anmol/models/anc_response_pojo.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../sync/base_service.dart';
import '../utils/common_class_db.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/request_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/app_utils.dart';
import '../utils/common_dialog_box.dart';
import '../utils/set_xml_ftd.dart';

class GetANCService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetANCService(this.dioClient, this.db);

  @override
  String get name => 'lb_ma_lancd'.tr();
  String get tag => "GET_BY_MODE";

  String? errorMessage;
  String? messageEC;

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

    try{
    final villageData = await getAllVillageList(db);

    int startIndex = 0;
    String resumeVillageCode = await db.getResumeVillageCodeForPwMedical(
      villageData.villageCodes,
    );
    AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);
    startIndex = villageData.villageCodes.indexOf(resumeVillageCode);

    if (startIndex == -1) {
      startIndex = 0;
    } else {
      villageCount = await db.getLoadedCountsForPwMedical(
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
      villageCountTemp = await db.getPwMedicalCountByVillageCode(
        villageData.villageCodes[k],
      );
      villageCount += await db.getPwMedicalCountByVillageCode(
        villageData.villageCodes[k],
      );
      AppLogger.e('villageCount:121 $villageCount', tag: name);

      int pageIndex = AppUtils.ancRecallStatus;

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
            5,
          );

          AppLogger.d('JSON Request:: $jsonRequest');

          final String jsonPayload = jsonEncode(jsonRequest);

          final int timeMillis = DateTime.now().millisecondsSinceEpoch;

          final String keel = AESUtil.generateInput(
            timeMillis.toString(),
            jsonPayload,
          );
          final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
          final requestPojo = RequestPojo(keel: keel, deel: deel);

          AppLogger.d('request:: ${requestPojo.toJson()}');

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
                  url: dotenv.env['API_BASE_URL']! + dotenv.env['GET_BY_MODE']!,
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

            final dynamic jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

            if (jsonData is! Map<String, dynamic>) {
              throw const FormatException('Invalid API response JSON');
            }

            final dynamic messageJson = jsonData['message'];

            final String apiMessage = messageJson is Map
                ? (messageJson['msg']?.toString() ?? '')
                : '';

            AppLogger.e(
              'API message: $apiMessage',
              tag: name,
            );

            if (apiMessage == 'No Data Found') {
              errorMessage = 'No Data Found';
              pageSizeCount = 0.0;

              AppLogger.e(
                'No ANC records found for village: $villageCode',
                tag: name,
              );
            } else if (apiMessage == 'Data Found') {
              final data = AncResponsePojo.fromJson(jsonData);
              AppLogger.e('DATA:anc ${data.data!.motherAnc}', tag: name);

              int totalRecords = int.tryParse(data.result!.totalRecords) ?? 0;
              int totalPageSize = int.tryParse(data.result!.count) ?? 1;
              double pageSize = totalRecords / totalPageSize;
              pageSizeCount = pageSize;
              await db.transaction(() async {
                for (var motherAnc in data.data!.motherAnc) {
                  // visit_date
                  List<String> visitDate = (motherAnc.ancDate.isEmpty)
                      ? [""]
                      : motherAnc.ancDate.split("T");

                  String ttCode = motherAnc.ttCode;
                  List<String> tt1Date = List.filled(2, "");
                  List<String> tt2Date = List.filled(2, "");
                  List<String> ttbDate = List.filled(2, "");

                  if (ttCode == "13") {
                    tt1Date = (motherAnc.ttCode.isEmpty)
                        ? [""]
                        : motherAnc.ttCode.split("T");
                  } else if (ttCode == "14") {
                    tt2Date = (motherAnc.ttCode.isEmpty)
                        ? [""]
                        : motherAnc.ttCode.split("T");
                  } else if (ttCode == "17") {
                    ttbDate = (motherAnc.ttCode.isEmpty)
                        ? [""]
                        : motherAnc.ttCode.split("T");
                  }

                  if (tt1Date[0].isEmpty) {
                    tt1Date[0] = "";
                  }
                  if (tt2Date.isEmpty || tt2Date[0].isEmpty) {
                    tt2Date[0] = "";
                  }
                  if (ttbDate[0].isEmpty) {
                    ttbDate[0] = "";
                  }

                  // death_date
                  List<String> deathDate = List.filled(2, "");
                  try {
                    deathDate = (motherAnc.deathDate.isEmpty)
                        ? [""]
                        : motherAnc.deathDate.split("T");
                  } catch (e) {
                    debugPrint(e.toString());
                    deathDate[0] = "";
                  }

                  // abortion_date
                  List<String> abortionDate = List.filled(2, "");
                  try {
                    abortionDate = (motherAnc.abortionDate.isEmpty)
                        ? [""]
                        : motherAnc.abortionDate.split("T");
                  } catch (e) {
                    debugPrint(e.toString());
                    abortionDate[0] = "";
                  }

                  String ashaId = motherAnc.ashaId;

                  int visitNumber = 0;
                  List<String> recordsList = await db.getBeneficiaryIdAncNew(
                    motherAnc.registrationNo,
                    motherAnc.caseNo,
                  );

                  String id = "";
                  if (recordsList.isNotEmpty) {
                    id = recordsList[1];
                    visitNumber = int.tryParse(recordsList[4]) ?? 0;
                  } else {
                    id = "";
                    continue; // skip only this record, not the rest of the page
                  }

                  String ancDate = "anc1_date";
                  int ancVisit =
                      int.tryParse(
                        (motherAnc.ancNo.isEmpty) ? "0" : motherAnc.ancNo,
                      ) ??
                      0;

                  bool con = visitNumber < ancVisit;

                  if (visitNumber < ancVisit) {
                    visitNumber = ancVisit;
                  }

                  if (ancVisit % 7 == 1) {
                    ancDate = "anc1_date";
                    db.insertAncVisit1(
                      ashaId,
                      id,
                      motherAnc.weight,
                      "${motherAnc.bpSystolic}/${motherAnc.bpDiastolic}",
                      motherAnc.hbGm,
                      motherAnc.urineTest,
                      motherAnc.ifaGiven,
                    );
                  } else if (ancVisit % 7 == 2) {
                    ancDate = "anc2_date";
                  } else if (ancVisit % 7 == 3) {
                    ancDate = "anc3_date";
                  } else if (ancVisit % 7 == 4) {
                    ancDate = "anc4_date";
                  } else if (ancVisit % 7 == 5) {
                    ancDate = "anc5_date";
                  } else if (ancVisit % 7 == 6) {
                    ancDate = "anc6_date";
                  } else if (ancVisit % 7 == 0) {
                    ancDate = "anc7_date";
                  }

                  if (id.isNotEmpty) {
                    final exists = await db.isAncExist(
                      id,
                      motherAnc.ancNo,
                      motherAnc.ancType,
                    );

                    if (!exists) {
                      String abortionIfAny = "false";
                      if (motherAnc.abortionIfAny == true) {
                        abortionIfAny = "true";
                      }

                      String maternalDeath = "false";
                      if (motherAnc.maternalDeath == true) {
                        maternalDeath = "true";
                      }

                      await db.insertOrUpdateAncVisit(
                        ashaId: motherAnc.ashaId,
                        mobileId: id,
                        rchId: motherAnc.registrationNo,
                        villageCode: motherAnc.villageCode,
                        anmId: motherAnc.anmId,
                        ancPlace: motherAnc.facilityPlaceAncDone,
                        ancDate: visitDate[0],
                        ancNo: motherAnc.ancNo,
                        pregWeek: "",
                        ancPeriod: motherAnc.ancType,
                        abortion: abortionIfAny,
                        abortionType: motherAnc.abortionType,
                        abortionFacility: motherAnc.inducedIndicateFacility,
                        abortionDate: motherAnc.abortionDate,
                        weight: motherAnc.weight,
                        dia: motherAnc.bpDiastolic,
                        sys: motherAnc.bpSystolic,
                        hb: motherAnc.hbGm,
                        urineSugar: motherAnc.urineTest,
                        urineAlbumin: motherAnc.urineAlbumin,
                        fasting: motherAnc.bloodSugarFasting,
                        postPrandial: motherAnc.bloodSugarPostPrandial,
                        tt1Date: tt1Date[0],
                        tt2Date: tt2Date[0],
                        ttBooster: ttbDate[0],
                        fa: motherAnc.faGiven,
                        ifa: motherAnc.ifaGiven,
                        fundalHeight: motherAnc.abdomanFh,
                        foetalHeartRate: motherAnc.abdomanFhs,
                        foetalPosition: motherAnc.abdomanFp,
                        foetalMovements: motherAnc.foetalMovements,
                        highRiskSymptoms: motherAnc.symptomsHighRisk,
                        otherHighRisk: "",
                        referralFacility: motherAnc.referralFacility,
                        maternalDeath: motherAnc.referralLocation,
                        probableCause: maternalDeath,
                        deathCause: motherAnc.deathReason,
                        placeReferral: deathDate[0],
                        caseNo: motherAnc.caseNo,
                      );
                    }
                  }

                  visitNumber = await db.getAncVisitCount(id);

                  String abortionIfAny = "false";
                  if (motherAnc.abortionIfAny == true) {
                    abortionIfAny = "true";
                  }

                  String maternalDeath = "false";
                  if (motherAnc.maternalDeath == true) {
                    maternalDeath = "true";
                  }

                  await db.serverANC(
                    registrationNo: '${motherAnc.sNo}',
                    caseNo: motherAnc.caseNo,
                    ancDate: motherAnc.ancDate,
                    ancNo: motherAnc.ancNo,
                    abortionIfAny: motherAnc.abortionIfAny,
                    abortionDate: motherAnc.abortionDate,
                    maternalDeath: maternalDeath,
                    ttCode: motherAnc.ttCode,
                    tt1Date: tt1Date[0],
                    tt2Date: tt2Date[0],
                    ttbDate: ttbDate[0],
                  );

                  if (abortionIfAny == "true") {
                    await db.updatePancStatusUpdate(
                      motherAnc.registrationNo,
                      int.parse(motherAnc.caseNo),
                    );
                  }
                }
                currentCount++;
              });
              // check if more pages
            } else {
              // morePages = false;
              errorMessage = apiMessage.isEmpty
                  ? 'Unexpected server response'
                  : apiMessage;

              throw Exception(errorMessage);

            }
          } else if (response.statusCode == 500 ||
              response.statusCode == 522 ||
              response.statusCode == 525) {
            AppUtils.ancRecallStatus = pageIndex - 1;
            CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
            throw Exception('Facing connection issue');
          } else if (response.statusCode == 401) {
            CommonDialogBox.showAlertDialog(
              message: "Session expired. Please login again.",
            );
            AppUtils.ancRecallStatus = pageIndex - 1;
            errorMessage = "401";
            throw Exception("401");
          } else {
            AppUtils.ancRecallStatus = pageIndex - 1;
            // morePages = false;
            errorMessage = "Error ${response.statusCode}";
            throw Exception(errorMessage!);
          }
        } catch (e, stack) {
          AppLogger.d('exception: $e');
          AppLogger.d('stack: $stack');
          AppUtils.ancRecallStatus = pageIndex - 1;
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
        AppUtils.ancRecallStatus = 0;
        await db.ancCountStatusUpdate(villageCode, 1);
      } else {
        handleECReg(
          errorECReg: errorMessage,
          messageEC: messageEC,
          hitCount: 1,
        );
      }
    }
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack',  tag: name);

      rethrow; // fail the step so the coordinator stops and can resume
    }
    innerCount = 1;
    await onProgress(1);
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

  @override
  void cancel() {
    // TODO: implement cancel
  }
}

int safeInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
