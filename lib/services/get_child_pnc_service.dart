import 'dart:convert';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/ipnc_response_pojo.dart';
import '../sync/base_service.dart';
import '../utils/app_logger.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/request_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';

import '../utils/aes_util.dart';
import 'package:easy_localization/easy_localization.dart';
import '../utils/app_utils.dart';
import '../utils/common_class_db.dart';
import '../utils/common_dialog_box.dart';
import '../utils/set_xml_ftd.dart';

class GetChildPncService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetChildPncService(this.dioClient, this.db);

  @override
  String get name => 'lb_ma_lcpd'.tr();

  String get tag => "GET_BY_MODE";

  String? errorChildPnc;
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
    try {
      final villageData = await getAllVillageList(db);

      int startIndex = 0;
      String resumeVillageCode = await db.getResumeVillageCodeForInfantPnc(
        villageData.villageCodes,
      );
      AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);
      startIndex = villageData.villageCodes.indexOf(resumeVillageCode);

      if (startIndex == -1) {
        startIndex = 0;
      } else {
        villageCount = await db.getLoadedCountsForInfantPnc(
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
        villageCountTemp = await db.getInfantPncCountByVillageCode(
          villageData.villageCodes[k],
        );
        villageCount += await db.getInfantPncCountByVillageCode(
          villageData.villageCodes[k],
        );
        AppLogger.e('villageCount:121 $villageCount', tag: name);

        int pageIndex = AppUtils.pncRecallStatus;

        pageSizeCount = 0.0;

        errorChildPnc = null;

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
              12,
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

              final dynamic jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

              if (jsonData is! Map<String, dynamic>) {
                throw const FormatException('Invalid API response format');
              }

              final dynamic messageJson = jsonData['message'];

              final String apiMessage = messageJson is Map
                  ? (messageJson['msg']?.toString() ?? '')
                  : '';

              AppLogger.e('API message: $apiMessage', tag: name);

              if (apiMessage == 'No Data Found') {
                errorChildPnc = 'No Data Found';
                pageSizeCount = 0.0;

                AppLogger.e(
                  'No infant PNC records found for village: $villageCode',
                  tag: name,
                );
              } else if (apiMessage == 'Data Found') {
                final data = IPNCResponsePojo.fromJson(jsonData);

                // Validate all required response fields before accessing them.
                if (data.message == null ||
                    data.data == null ||
                    data.result == null) {
                  throw const FormatException(
                    'Incomplete API response: message, data, or result is null',
                  );
                }

                final infantPncList = data.data!.infantPnc;
                final totalRecords =
                    int.tryParse(data.result!.totalRecords) ?? 0;
                final totalPageSize = int.tryParse(data.result!.count) ?? 1;

                AppLogger.e(
                  'Infant PNC records: ${infantPncList.length}',
                  tag: name,
                );

                pageSizeCount = totalPageSize > 0
                    ? totalRecords / totalPageSize
                    : 0.0;

                AppLogger.e('DATA:anc ${data.data!.infantPnc}', tag: name);

                if (data.message!.msg == "Data Found") {
                  int totalRecords =
                      int.tryParse(data.result!.totalRecords) ?? 0;
                  int totalPageSize = int.tryParse(data.result!.count) ?? 1;
                  double pageSize = totalRecords / totalPageSize;
                  pageSizeCount = pageSize;
                  await db.transaction(() async {
                    for (var infantPnc in data.data!.infantPnc) {
                      final String id;
                      final String infantNo;
                      // Call the Drift method
                      final recordsList = await db.getBeneficiaryIdANCNew(
                        infantPnc.registrationNo, // Flutter getter style
                        infantPnc.caseNo,
                      );

                      if (recordsList.isNotEmpty) {
                        int.parse(recordsList[0]);
                        id = recordsList[1];
                        infantNo = recordsList[3];

                        // You can use caseNo1, _id, ecId here
                      } else {
                        continue; // skip this iteration
                      }

                      try {
                        List<String> pncDate = (infantPnc.pncDate.isEmpty)
                            ? ['']
                            : infantPnc.pncDate.split('T');

                        await db.serverChildPnc(
                          infantRegistration: infantPnc.registrationNo,
                          infantDeath: infantPnc.infantDeath,
                          pncNo: infantPnc.pncNo,
                        );

                        await db.updateInsertPncInfant(
                          ashaId: infantPnc.ashaId,
                          mobileId: id,
                          villageCode: infantPnc.villageCode,
                          anmId: infantPnc.anmId,
                          rchId: infantPnc.registrationNo,
                          childRchId: infantPnc.infantRegistration,
                          pnc: infantPnc.pncType,
                          pncVisit: infantPnc.pncNo,
                          pncDate1: pncDate.toString(),
                          bWeight: infantPnc.infantWeight,
                          dangerSign1: infantPnc.dangerSignInfant,
                          signOther: infantPnc.dangerSignInfantOther,
                          refer1: infantPnc.referralFacilityInfant,
                          referOther: infantPnc.referralLocationOtherInfant,
                          infantDeath2: infantPnc.infantDeath,
                          deathDate1: infantPnc.infantDeathDate,
                          deathCause1: infantPnc.infantDeathReason,
                          deathCOther: infantPnc.infantDeathReasonOther,
                          placeDeath1: infantPnc.placeOfDeath,
                          remark: infantPnc.remarks,
                          infantNo: infantNo,
                        );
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
                  errorChildPnc = apiMessage.isEmpty
                      ? 'Unexpected server response'
                      : apiMessage;

                  throw Exception(errorChildPnc);
                }
              }
            } else if (response.statusCode == 500 ||
                response.statusCode == 522 ||
                response.statusCode == 525) {
              AppUtils.pncRecallStatus = pageIndex - 1;
              CommonDialogBox.showAlertDialog(
                message: 'Facing connection issue',
              );
              throw Exception('Facing connection issue');
            } else if (response.statusCode == 401) {
              CommonDialogBox.showAlertDialog(
                message: "Session expired. Please login again.",
              );
              AppUtils.pncRecallStatus = pageIndex - 1;
              errorChildPnc = "401";
              throw Exception("401");
            } else {
              AppUtils.pncRecallStatus = pageIndex - 1;
              // morePages = false;
              errorChildPnc = "Error ${response.statusCode}";
              throw Exception(errorChildPnc!);
            }
          } catch (e, stack) {
            AppLogger.d('exception: $e');
            AppLogger.d('stack: $stack');
            AppUtils.pncRecallStatus = pageIndex - 1;
            // morePages = false;
            errorChildPnc = e.toString().replaceFirst('Exception: ', '');
            try {
              await handleECReg(
                errorECReg: errorChildPnc,
                messageEC: messageEC,
                hitCount: 1,
              );
            } catch (_) {}
            rethrow; // stop here, never move on to the next page/village
          }
        } while (pageIndex <= pageSizeCount);

        // update DB status if success
        if (errorChildPnc == null || errorChildPnc == "No Data Found") {
          AppUtils.pncRecallStatus = 0;
          await db.infantPncCountStatusUpdate(villageCode, 1);
        } else {
          handleECReg(
            errorECReg: errorChildPnc,
            messageEC: messageEC,
            hitCount: 1,
          );
        }
      }
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);

      rethrow; // fail the step so the coordinator stops and can resume
    }
    innerCount = 1;
    await onProgress(1);
  }

  String? cleanDate(String? input) {
    if (input == null ||
        input.isEmpty ||
        input.contains('1900-01-01') ||
        input == 'null') {
      return null;
    }
    final parts = input.split('T');
    return parts.isNotEmpty ? parts.first : null;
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
