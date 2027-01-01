import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/delivery_response_pojo.dart';
import '../models/request_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_utils.dart';
import '../utils/common_class_db.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';
import '../utils/set_xml_ftd.dart';

class GetDeliveryService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetDeliveryService(this.dioClient, this.db);

  @override
  String get name => 'lb_ma_ldd'.tr();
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
    try {
    final DateTime now = DateTime.now();
    final String cdate = "${now.year.toString().padLeft(4,'0')}-"
        "${now.month.toString().padLeft(2,'0')}-"
        "${now.day.toString().padLeft(2,'0')}";


    final villageData = await getAllVillageList(db);

    int startIndex = 0;
    String resumeVillageCode = await db.getResumeVillageCodeForDelivery(
      villageData.villageCodes,
    );
    AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);
    startIndex = villageData.villageCodes.indexOf(resumeVillageCode);

    if (startIndex == -1) {
      startIndex = 0;
    } else {
      villageCount = await db.getLoadedCountsForDelivery(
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

      int pageIndex = AppUtils.deliveryRecallStatus;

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
            6,
          );

          AppLogger.d('JSON Request:: $jsonRequest',  tag: name);

          final String jsonPayload = jsonEncode(jsonRequest);

          final int timeMillis = DateTime.now().millisecondsSinceEpoch;

          final String keel = AESUtil.generateInput(
            timeMillis.toString(),
            jsonPayload,
          );
          final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
          final requestPojo = RequestPojo(keel: keel, deel: deel);

          AppLogger.d('request:: ${requestPojo.toJson()}',tag: name);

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

            final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

            final data = DeliveryResponsePojo.fromJson(jsonData);

            AppLogger.e('DATA:anc ${data.data?.motherDelivery}', tag: name);

            if (data.message!.msg == "Data Found") {
              int totalRecords = int.tryParse(data.result!.totalRecords) ?? 0;
              int totalPageSize = int.tryParse(data.result!.count) ?? 1;
              double pageSize = totalRecords / totalPageSize;
              pageSizeCount = pageSize;
              await db.transaction(() async {
                for (var motherDelivery in data.data!.motherDelivery) {
                  final String id;
                  // Call the Drift method
                  final recordsList = await db.getBeneficiaryIdANCNew(
                    motherDelivery.registrationNo, // Flutter getter style
                    motherDelivery.caseNo,
                  );

                  if (recordsList.isNotEmpty) {
                    int.parse(recordsList[0]);
                    id = recordsList[1];

                    // You can use caseNo1, _id, ecId here
                  } else {
                    continue; // skip this iteration
                  }

                  try {
                    // Split dates safely
                    final dob = (motherDelivery.deliveryDate.isNotEmpty)
                        ? motherDelivery.deliveryDate.split('T')
                        : [''];
                    final dischargeDate =
                        (motherDelivery.dischargeDate.isNotEmpty)
                        ? motherDelivery.dischargeDate.split('T')
                        : [''];
                    final jsyPaidDate = (motherDelivery.jsyPaidDate.isNotEmpty)
                        ? motherDelivery.jsyPaidDate.split('T')
                        : [''];

                    // Update re-registration status
                    if (motherDelivery.reRegDone == "0") {
                      await db.updateReRegStatus(
                        motherDelivery.registrationNo,
                        motherDelivery.caseNo,
                      );
                    }

                    // Parse delivery outcomes safely
                    int deliveryCount = 0;
                    if (motherDelivery.deliveryOutcomes.isNotEmpty &&
                        motherDelivery.deliveryOutcomes != 'null') {
                      deliveryCount =
                          int.tryParse(motherDelivery.deliveryOutcomes) ?? 0;
                    }

                    // Insert delivery record
                    await db.serverDelivery(
                      motherDelivery.registrationNo,
                      dob[0],
                      motherDelivery.deliveryPlace,
                      motherDelivery.deliveryType,
                      motherDelivery.liveBirth,
                      motherDelivery.deliveryComplication,
                      motherDelivery.caseNo,
                      motherDelivery.financialYr,
                    );

                    // Insert delivery details for tracking
                    await db.insertDelivery(
                      motherDelivery.ashaId,
                      id,
                      motherDelivery.registrationNo,
                      motherDelivery.villageCode,
                      motherDelivery.anmId,
                      dob[0],
                      motherDelivery.deliveryTime,
                      motherDelivery.deliveryPlace,
                      motherDelivery.deliveryLocation,
                      motherDelivery.deliveryConductedBy,
                      motherDelivery.deliveryConductedOther,
                      motherDelivery.deliveryType,
                      motherDelivery.deliveryComplication,
                      '',
                      '0',
                      motherDelivery.deathCause,
                      motherDelivery.deliveryOutcomes,
                      motherDelivery.liveBirth,
                      motherDelivery.stillBirth,
                      dischargeDate[0],
                      motherDelivery.dischargeTime,
                      motherDelivery.jsyBeneficiary,
                      jsyPaidDate[0],
                      motherDelivery.jsyChequeNo,
                      motherDelivery.deliveryLocationId,
                      motherDelivery.healthSubFacilityCode,
                    );

                    // Handle multiple deliveries (twins, triplets, etc.)
                    for (int index = 1; index < deliveryCount; index++) {
                      final difference =
                          int.tryParse(motherDelivery.liveBirth) ?? 0;

                      final motherRowCount = await db.getMotherRowRecords(
                        motherDelivery.registrationNo,
                        motherDelivery.caseNo,
                      );

                      if (index < difference && motherRowCount <= index) {
                        final parentData = await db.getParentDetails(
                          motherDelivery.registrationNo,
                        );

                        await db.insertTwins(
                          ashaId: motherDelivery.ashaId,
                          id: id,
                          name1: parentData[0],
                          hname1: parentData[1],
                          mobile1: parentData[2],
                          dob: parentData[3],
                          mstate: parentData[4],
                          dplace1: motherDelivery.deliveryPlace,
                          dtype1: motherDelivery.deliveryType,
                          cdate: cdate,
                          liveBirth: motherDelivery.liveBirth,
                          infantNo: 0,
                          rchId: motherDelivery.registrationNo,
                          religion: '0',
                          caste: '0',
                          ecNo: parentData[5],
                          stateCode: stateCode,
                          districtCode: districtCode.toString(),
                          healthblockCode: healthBlockCode.toString(),
                          talukaCode: talukaCode.toString(),
                          healthfacilityCode: healthFacilityCode.toString(),
                          healthsubfacilityCode: healthSubFacilityCode.toString(),
                          healthFacilityType: healthFacilityType.toString(),
                          anmId: anmId,
                          villageCode: motherDelivery.villageCode,
                          caseNumber: motherDelivery.caseNo,
                          financialYear: motherDelivery.financialYr,
                          motherQRCode: '',
                          entryType: '4',
                          hbsAgTest: parentData[6],
                          hbsAgDate: parentData[7],
                          hbsAgResult: parentData[8],
                        );
                      }
                    }

                    // Update ANC status if DOB exists
                    if (dob[0].isNotEmpty) {
                      await db.updatePancStatusUpdate(
                        motherDelivery.registrationNo,
                        int.parse(motherDelivery.caseNo),
                      );
                    }
                  } catch (e) {
                    if (kDebugMode) {
                      print('Error processing delivery: $e');
                    }
                  }
                }
                currentCount++;
              });
              // check if more pages
            }
            else {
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
            AppUtils.deliveryRecallStatus = pageIndex - 1;
            CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
            throw Exception('Facing connection issue');
          } else if (response.statusCode == 401) {
            CommonDialogBox.showAlertDialog(
              message: "Session expired. Please login again.",
            );
            AppUtils.deliveryRecallStatus = pageIndex - 1;
            errorMessage = "401";
            throw Exception("401");
          } else {
            AppUtils.deliveryRecallStatus = pageIndex - 1;
            // morePages = false;
            errorMessage = "Error ${response.statusCode}";
            throw Exception(errorMessage!);
          }
        } catch (e, stack) {
          AppLogger.d('exception: $e');
          AppLogger.d('stack: $stack');
          AppUtils.deliveryRecallStatus = pageIndex - 1;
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
        AppUtils.deliveryRecallStatus = 0;
        await db.deliveryCountStatusUpdate(villageCode, 1);
      } else {
        handleECReg(
          errorECReg: errorMessage,
          messageEC: messageEC,
          hitCount: 1,
        );
      }
    }
    }catch (e, stack) {
      AppLogger.d('exception:outer $e',tag: name);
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
