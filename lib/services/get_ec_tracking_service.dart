import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';


import '../models/ect_response_pojo.dart';
import '../models/request_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/app_utils.dart';
import '../utils/common_class_db.dart';
import '../utils/common_dialog_box.dart';
import '../utils/set_xml_ftd.dart';

class GetEcTrackingService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetEcTrackingService(this.dioClient, this.db);

  @override
  String get name => 'lb_ma_lectd'.tr();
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
    // int totalCount = await db.getAllECRegCount();
    try {
      final villageData = await getAllVillageList(db);
      // AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);
      int startIndex = 0;
      String resumeVillageCode = await db.getResumeVillageCodeForEcTracking(
        villageData.villageCodes,
      );
      // AppLogger.e('resumeVillageCode: $resumeVillageCode', tag: name);
      startIndex = villageData.villageCodes.indexOf(resumeVillageCode);
      // AppLogger.e('startIndex: $startIndex', tag: name);
      if (startIndex == -1) {
        startIndex = 0;
      } else {
        villageCount = await db.getLoadedCountsForEcTracking(
          villageData.villageCodes,
        );
        // AppLogger.e('villageCount: $villageCount', tag: name);
      }

      for (int k = startIndex; k < villageData.villageCodes.length; k++) {
        String villageCode = villageData.villageCodes[k];
        // AppLogger.e('villageCode: $villageCode', tag: name);
        String villageName = await db.getVillageNameByVillageCode(villageCode);
        // AppLogger.e('villageName: $villageName', tag: name);
        if (villageName.isEmpty || villageName == "0") {
          villageName = "MCTS";
        }
        villageCountTemp = await db.getECTrackingCountByVillageCode(
          villageData.villageCodes[k],
        );
        villageCount += await db.getECTrackingCountByVillageCode(
          villageData.villageCodes[k],
        );
        // AppLogger.e('villageCountTemp: $villageCountTemp', tag: name);
        // AppLogger.e('villageCount:1 $villageCount', tag: name);

        int pageIndex = AppUtils.ectRecallStatus;

        pageSizeCount = 0.0;

        errorMessage = null;
        // bool morePages = true;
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
              2,
            );

            AppLogger.d('JSON Request:: $jsonRequest');

            final String jsonPayload = jsonEncode(jsonRequest);

            final int timeMillis = DateTime
                .now()
                .millisecondsSinceEpoch;

            final String keel = AESUtil.generateInput(
              timeMillis.toString(),
              jsonPayload,
            );
            final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
            final requestPojo = RequestPojo(keel: keel, deel: deel);

            // AppLogger.d('keel:: $keel');
            // AppLogger.d('deel:: $deel');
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

            // AppLogger.e(
            //   'Response:decryptedResponse $decryptedResponse',
            //   tag: name,
            // );

            if (response.statusCode == 200) {
              if (kDebugMode) {
                try {
                  db.insertServerResponse(
                    url: dotenv.env['API_BASE_URL']! +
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
              // AppLogger.e('DATA:data111 $jsonData', tag: name);
              final data = EctResponsePojo.fromJson(jsonData);
              // AppLogger.e('DATA:data $data', tag: name);
              AppLogger.e(
                'DATA:ecRegistration ${data.data?.ecTracking}',
                tag: name,
              );

              if (data.message?.msg == "Data Found") {
                int totalRecords =
                    int.tryParse(data.result?.totalRecords ?? "0") ?? 0;
                int totalPageSize = int.tryParse(data.result?.count ?? "0") ??
                    1;
                double pageSize = totalRecords / totalPageSize;
                pageSizeCount = pageSize;
                await db.transaction(() async {
                  for (var ec in data.data!.ecTracking) {
                    final String ecNo1;
                    final String id;
                    final String reRegStatus;
                    final visitDateRaw =
                        data.data!.ecTracking.first.visitDate;

                    final visitDateParts = visitDateRaw.isEmpty
                        ? [""]
                        : visitDateRaw.split("T");

                    final recordsList = await db.getEcIdNew(
                        ec.registrationNo.toString());

                    if (recordsList.isNotEmpty) {
                      ecNo1 = recordsList[0];
                      id = recordsList[1];
                      reRegStatus = recordsList[2];

                      // use ecNo1, id, reRegStatus
                    } else {
                      continue; // same as Java
                    }
                    String? caseNo = await db.getCaseNoFromEcs(
                      ec.registrationNo.toString(),
                    );
                    AppLogger.e('Case:inside $caseNo', tag: name);
                    if (caseNo == ec.caseNo) {
                      if (reRegStatus == 'S') {
                        final dat = await db.serverECTracking(
                          stateCode: ec.stateCode.toString(),
                          districtCode: ec.districtCode.toString(),
                          ruralUrban: ec.ruralUrban,
                          healthBlockCode: ec.healthBlockCode.toString(),
                          talukaCode: ec.talukaCode,
                          healthFacilityType: ec.healthFacilityType.toString(),
                          healthFacilityCode: ec.healthSubFacilityCode
                              .toString(),
                          villageCode: ec.villageCode.toString(),
                          financialYear: ec.financialYear.toString(),
                          registerSrno: ec.registrationNo.toString(),
                          visitDate: ec.visitDate,
                          visitNo: ec.visitNo.toString(),
                          method: ec.method,
                          other: ec.other,
                          pregnant: reRegStatus,
                          mobileId: ec.mobileId.toString(),
                          pregnantTest: ec.pregnantTest,
                          healthSubFacilityCode: ec.healthSubFacilityCode
                              .toString(),
                          registrationNo: ec.registrationNo.toString(),
                          financialYr: ec.financialYr,
                          caseNo: ec.caseNo.toString(),
                        );
                        AppLogger.d('data:if_inside $dat');

                        await db.insertOrUpdateEcsTracking(
                            ecNo1,
                            ec.registrationNo.toString(),
                            ec.caseNo.toString(),
                            id,
                            visitDateParts[0],
                            ec.pregnant,
                            ec.pregnantTest,
                            ec.method,
                            ec.other,
                            ec.visitNo.toString(),
                            ec.ashaId.toString(),
                            ec.anmId.toString(),
                            ec.villageCode.toString(),
                            ec.pregnantTest,
                            ec.methodRecdDate.toString());
                      } else {
                        final dat = await db.serverECTracking(
                          stateCode: ec.stateCode.toString(),
                          districtCode: ec.districtCode.toString(),
                          ruralUrban: ec.ruralUrban,
                          healthBlockCode: ec.healthBlockCode.toString(),
                          talukaCode: ec.talukaCode,
                          healthFacilityType: ec.healthFacilityType.toString(),
                          healthFacilityCode: ec.healthSubFacilityCode
                              .toString(),
                          villageCode: ec.villageCode.toString(),
                          financialYear: ec.financialYear.toString(),
                          registerSrno: ec.registrationNo.toString(),
                          visitDate: ec.visitDate,
                          visitNo: ec.visitNo.toString(),
                          method: ec.method,
                          other: ec.other,
                          pregnant: ec.pregnant,
                          mobileId: ec.mobileId.toString(),
                          pregnantTest: ec.pregnantTest,
                          healthSubFacilityCode: ec.healthSubFacilityCode
                              .toString(),
                          registrationNo: ec.registrationNo.toString(),
                          financialYr: ec.financialYr,
                          caseNo: ec.caseNo.toString(),
                        );
                        AppLogger.d('data:if_inside $dat');

                        await db.insertOrUpdateEcsTracking(
                            ecNo1,
                            ec.registrationNo.toString(),
                            ec.caseNo.toString(),
                            id,
                            visitDateParts[0],
                            ec.pregnant,
                            ec.pregnantTest,
                            ec.method,
                            ec.other,
                            ec.visitNo.toString(),
                            ec.ashaId.toString(),
                            ec.anmId.toString(),
                            ec.villageCode.toString(),
                            ec.pregnantTest,
                            ec.methodRecdDate.toString());
                      }
                      currentCount++;
                      // onProgress.call(currentCount, villageName);
                    }
                  }
                });
                // check if more pages
                // morePages = pageIndex < pageSizeCount;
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
              AppUtils.ectRecallStatus = pageIndex - 1;
              CommonDialogBox.showAlertDialog(
                  message: 'Facing connection issue');
              throw Exception('Facing connection issue');
            } else if (response.statusCode == 401) {
              CommonDialogBox.showAlertDialog(
                message: "Session expired. Please login again.",
              );
              AppUtils.ectRecallStatus = pageIndex - 1;
              errorMessage = "401";
              throw Exception("401");
            } else {
              AppUtils.ectRecallStatus = pageIndex - 1;
              // morePages = false;
              errorMessage = "Error ${response.statusCode}";
              throw Exception(errorMessage!);
            }
          } catch (e, stack) {
            AppLogger.d('exception: $e');
            AppLogger.d('stack: $stack');
            AppUtils.ectRecallStatus = pageIndex - 1;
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
          AppUtils.ectRecallStatus = 0;
          await db.ecTrackingCountStatusUpdate(villageCode, 1);
        } else {
          handleECReg(
            errorECReg: errorMessage,
            messageEC: messageEC,
            hitCount: 1,
          );
        }
      }
    }catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);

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
