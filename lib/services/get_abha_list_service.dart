import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/abha_response_pojo.dart';
import '../models/request_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/app_utils.dart';
import '../utils/common_class_db.dart';

import '../utils/set_xml_ftd.dart';
import 'package:easy_localization/easy_localization.dart';

class GetAbhaListService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetAbhaListService(this.dioClient, this.db);

  @override
  String get name => 'loading_abha_details'.tr();
  String get tag => "GET_BY_MODE";

  String? errorAbhaList;
  String? messageEC;

  @override
  int innerCount = 0;
  int villageCount = 0;
  int villageCountTemp = 0;
  int currentCount = 0;
  double pageSizeCount = 0.0;

  @override
  Future<void> execute(int startInnerIndex, Future<void> Function(int innerIndex) onProgress) async {
    try {
      final villageData = await getAllVillageList(db);

      int startIndex = 0;
      String resumeVillageCode =
      await db.getResumeVillageCodeForEcReg(villageData.villageCodes);

      AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);

      startIndex = villageData.villageCodes.indexOf(resumeVillageCode);

      if (startIndex == -1) {
        startIndex = 0;
      } else {
        villageCount =
        await db.getLoadedCountsForEcReg(villageData.villageCodes);
      }

      AppLogger.e('villageCount: $villageCount', tag: name);

      for (int k = startIndex; k < villageData.villageCodes.length; k++) {
        String villageCode = villageData.villageCodes[k];

        AppLogger.e('villageCode: $villageCode', tag: name);

        String villageName =
        await db.getVillageNameByVillageCode(villageCode);

        AppLogger.e('villageName: $villageName', tag: name);

        if (villageName.isEmpty || villageName == "0") {
          villageName = "MCTS";
        }

        villageCountTemp =
        await db.getECRegCountByVillageCode(villageCode);

        villageCount +=
        await db.getECRegCountByVillageCode(villageCode);

        AppLogger.e('villageCount:121 $villageCount', tag: name);

        int pageIndex = AppUtils.abhaRecallStatus;
        pageSizeCount = 0.0;
        errorAbhaList = null;

        final anmId = await MySecurePreferences.readString('AnmId');
        final stateCode =
        await MySecurePreferences.readString('selectedStateCode');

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
              14,
            );

            final String jsonPayload = jsonEncode(jsonRequest);

            final int timeMillis =
                DateTime.now().millisecondsSinceEpoch;

            final String keel =
            AESUtil.generateInput(timeMillis.toString(), jsonPayload);

            final String deel =
            AESUtil.getDeelHashKey(timeMillis.toString());

            final requestPojo = RequestPojo(keel: keel, deel: deel);

            final response = await dioClient.dio.post(
              dotenv.env['GET_BY_MODE'] ?? "",
              data: requestPojo.toJson(),
            );

            dioClient.dio.options.headers = {
              'Content-Type': 'application/json',
            };

            final decryptedResponse =
            await AESUtil.decryptAsync(response.data['response']);

            if (response.statusCode == 200) {
              final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

              final data = AbhaResponsePojo.fromJson(jsonData);

              AppLogger.e(
                'DATA:anc ${data.data?.abhaRegistration}',
                tag: name,
              );

              if (data.message?.msg == "Data Found") {

                int totalRecords =
                    int.tryParse(data.result?.totalRecords ?? "0") ?? 0;

                int totalPageSize =
                    int.tryParse(data.result?.count ?? "1") ?? 1;

                double pageSize =
                totalPageSize == 0 ? 0 : totalRecords / totalPageSize;

                pageSizeCount = pageSize;

                await db.transaction(() async {

                  final abhaList =
                      data.data?.abhaRegistration ?? [];

                  for (var abhaRegistration in abhaList) {

                    String? registrationNo =
                        abhaRegistration.registrationNo;

                    String? healthId =
                        abhaRegistration.healthId;

                    String? healthIdNumber =
                        abhaRegistration.healthIdNumber;

                    String? namePw =
                        abhaRegistration.namePW;

                    String? address =
                        abhaRegistration.address;

                    String? birthDate;
                    try {
                      final bd = abhaRegistration.birthDate;
                      birthDate =
                      bd.isEmpty ? null : bd.split('T').first;
                    } catch (_) {}

                    String? createdOn;
                    try {
                      final cd = abhaRegistration.createdOn;
                      createdOn =
                      cd.isEmpty ? null : cd.split('T').first;
                    } catch (_) {}

                    List<String> recordsList =
                    await db.getEcIdNew(registrationNo);

                    String? ecNo1;
                    String? id;

                    if (recordsList.isNotEmpty) {
                      ecNo1 = recordsList[0];
                      if (recordsList.length > 1) {
                        id = recordsList[1];
                      }
                    }

                    await db.insertHealthIdFTDData(
                      name: '',
                      gender: '',
                      healthIdNumber: healthIdNumber,
                      dob: '',
                      stateCode: '',
                      districtCode: '',
                      healthId: healthId ?? '',
                      mobileNo: '',
                      createdExisting: '',
                      registrationNo: registrationNo,
                      rchId: registrationNo ?? '',
                      mobileId: ecNo1 ?? '',
                      consentDate: createdOn ?? '',
                      createdOn: createdOn ?? '',
                      nameMatchScore:
                      abhaRegistration.nameMatchScoreAsAbha,
                      internalId: id ?? '',
                      linkStatus: '1',
                      linkMessage: 'Success',
                      isConsentGiven:
                      abhaRegistration.isConsentGiven,
                      nameAsRch: namePw ?? '',
                      addressAsRch: address ?? '',
                      dobAsRch: birthDate ?? '',
                      stateCodeRch:
                      abhaRegistration.stateCodeRch,
                      districtCodeRch:
                      abhaRegistration.districtCodeRch,
                      healthblockCodeRch:
                      abhaRegistration.healthblockCodeRch,
                      healthfacilityCodeRch:
                      abhaRegistration.healthfacilityCodeRch,
                      healthsubfacilityCodeRch:
                      abhaRegistration.healthsubfacilityCodeRch,
                      villageCodeRch:
                      abhaRegistration.villageCodeRch,
                    );
                  }

                  currentCount++;
                });

              } else {
                errorAbhaList = data.message?.msg;
                if (errorAbhaList == "No Data Found") {
                  pageSizeCount = 0; // nothing more to fetch for this village
                } else {
                  throw Exception(
                    errorAbhaList ?? 'Unexpected server response',
                  );
                }
              }

            } else {
              errorAbhaList = "Error ${response.statusCode}";
              AppUtils.abhaRecallStatus = pageIndex - 1;
              throw Exception(errorAbhaList!);
            }

          } catch (e, stack) {
            AppLogger.d('exception: $e');
            AppLogger.d('stack: $stack');
            AppUtils.abhaRecallStatus = pageIndex - 1;
            errorAbhaList = e.toString().replaceFirst('Exception: ', '');
            try {
              await handleECReg(
                errorECReg: errorAbhaList,
                messageEC: messageEC,
                hitCount: 1,
              );
            } catch (_) {}
            rethrow; // stop here, never move on to the next page/village
          }

        } while (pageIndex <= pageSizeCount);

        if (errorAbhaList == null ||
            errorAbhaList == "No Data Found") {
          AppUtils.abhaRecallStatus = 0;
          await db.abhaCountStatusUpdate(villageCode, 1);
        } else {
          handleECReg(
            errorECReg: errorAbhaList,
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
