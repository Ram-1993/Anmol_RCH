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
import '../utils/common_dialog_box.dart';
import '../utils/set_xml_ftd.dart';

class GetAbhaListService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetAbhaListService(this.dioClient, this.db);

  @override
  String get name => "GET_BY_MODE";

  String? errorAbhaList;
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
    void Function(int innerIndex) onProgress,
  ) async {
    try {
      final villageData = await getAllVillageList(db);

      int startIndex = 0;
      String resumeVillageCode = await db.getResumeVillageCodeForEcReg(
        villageData.villageCodes,
      );
      AppLogger.e('villageData: ${villageData.villageCodes}', tag: name);
      startIndex = villageData.villageCodes.indexOf(resumeVillageCode);

      if (startIndex == -1) {
        startIndex = 0;
      } else {
        villageCount = await db.getLoadedCountsForEcReg(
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
        villageCountTemp = await db.getECRegCountByVillageCode(
          villageData.villageCodes[k],
        );
        villageCount += await db.getECRegCountByVillageCode(
          villageData.villageCodes[k],
        );
        AppLogger.e('villageCount:121 $villageCount', tag: name);

        int pageIndex = AppUtils.abhaRecallStatus;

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
              14,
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
              'Connection': 'close',
            };

            final decryptedResponse = AESUtil.getDecryptString(
              response.data['response'],
            );

            if (response.statusCode == 200) {
              if (kDebugMode) {
                try {
                  db.insertServerResponse(
                    url:
                        dotenv.env['API_BASE_URL']! +
                        dotenv.env['GET_BY_MODE']!,
                    envelope: '',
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

              final jsonData = jsonDecode(decryptedResponse);

              final data = AbhaResponsePojo.fromJson(jsonData);

              AppLogger.e('DATA:anc ${data.data!.abhaRegistration}', tag: name);

              if (data.message!.msg == "Data Found") {
                int totalRecords = int.tryParse(data.result!.totalRecords) ?? 0;
                int totalPageSize = int.tryParse(data.result!.count) ?? 1;
                double pageSize = totalRecords / totalPageSize;
                pageSizeCount = pageSize;
                await db.transaction(() async {
                  for (var abhaRegistration in data.data!.abhaRegistration) {
                    String? stateCode;
                    String? districtCode;
                    String? registrationNo;
                    String? caseNo;
                    String? healthId;
                    String? healthIdNumber;
                    String? namePw;
                    String? birthDate;
                    String? address;
                    String? registrationDate;
                    String? ipAddress;
                    String? createdBy;
                    String? createdOn;
                    String? isConsentGiven;
                    String? hidLinkedDate;
                    String? nameAsAbha;
                    String? dobAsAbha;
                    String? mobileNoAsAbha;
                    String? nameMatchScoreAsAbha;
                    String? approvedAbhaLogic;
                    String? approvedAbhaLogic1;
                    String? sourceId;

                    String? stateCodeRch;
                    String? districtCodeRch;
                    String? healthblockCodeRch;
                    String? healthfacilityCodeRch;
                    String? healthsubfacilityCodeRch;
                    String? villageCodeRch;

                    try {
                      stateCode = abhaRegistration.stateCode;
                    } catch (e) {
                      debugPrint("Error reading stateCode: $e");
                    }

                    try {
                      districtCode = abhaRegistration.districtCode;
                    } catch (e) {
                      debugPrint("Error reading districtCode: $e");
                    }

                    try {
                      registrationNo = abhaRegistration.registrationNo;
                    } catch (e) {
                      debugPrint("Error reading registrationNo: $e");
                    }

                    try {
                      caseNo = abhaRegistration.caseNo;
                    } catch (e) {
                      debugPrint("Error reading caseNo: $e");
                    }

                    try {
                      healthId = abhaRegistration.healthId;
                    } catch (e) {
                      debugPrint("Error reading healthId: $e");
                    }

                    try {
                      healthIdNumber = abhaRegistration.healthIdNumber;
                    } catch (e) {
                      debugPrint("Error reading healthIdNumber: $e");
                    }

                    try {
                      namePw = abhaRegistration.namePW;
                    } catch (e) {
                      debugPrint("Error reading namePw: $e");
                    }

                    try {
                      final bd = abhaRegistration.birthDate;
                      birthDate = (bd.isEmpty) ? null : bd.split('T').first;
                    } catch (e) {
                      debugPrint("Error parsing birthDate: $e");
                    }

                    try {
                      address = abhaRegistration.address;
                    } catch (e) {
                      debugPrint("Error reading address: $e");
                    }

                    try {
                      final rd = abhaRegistration.registrationDate;
                      registrationDate = (rd.isEmpty)
                          ? null
                          : rd.split('T').first;
                    } catch (e) {
                      debugPrint("Error parsing registrationDate: $e");
                    }

                    try {
                      ipAddress = abhaRegistration.ipAddress;
                    } catch (e) {
                      debugPrint("Error reading ipAddress: $e");
                    }

                    try {
                      createdBy = abhaRegistration.createdBy;
                    } catch (e) {
                      debugPrint("Error reading createdBy: $e");
                    }

                    try {
                      final cd = abhaRegistration.createdOn;
                      createdOn = (cd.isEmpty) ? null : cd.split('T').first;
                    } catch (e) {
                      debugPrint("Error parsing createdOn: $e");
                    }

                    try {
                      isConsentGiven = abhaRegistration.isConsentGiven;
                    } catch (e) {
                      debugPrint("Error reading isConsentGiven: $e");
                    }

                    try {
                      final hd = abhaRegistration.hidLinkedDate;
                      hidLinkedDate = (hd.isEmpty) ? null : hd.split('T').first;
                    } catch (e) {
                      debugPrint("Error parsing hidLinkedDate: $e");
                    }

                    try {
                      nameAsAbha = abhaRegistration.nameAsAbha;
                    } catch (e) {
                      debugPrint("Error reading nameAsAbha: $e");
                    }

                    try {
                      final dob = abhaRegistration.dobAsAbha;
                      dobAsAbha = (dob.isEmpty) ? null : dob.split('T').first;
                    } catch (e) {
                      debugPrint("Error parsing dobAsAbha: $e");
                    }

                    try {
                      mobileNoAsAbha = abhaRegistration.mobileNoAsAbha;
                    } catch (e) {
                      debugPrint("Error reading mobileNoAsAbha: $e");
                    }

                    try {
                      nameMatchScoreAsAbha =
                          abhaRegistration.nameMatchScoreAsAbha;
                    } catch (e) {
                      debugPrint("Error reading nameMatchScoreAsAbha: $e");
                    }

                    try {
                      approvedAbhaLogic = abhaRegistration.approvedAbhaLogic;
                      approvedAbhaLogic1 = approvedAbhaLogic;
                    } catch (e) {
                      debugPrint("Error reading approvedAbhaLogic: $e");
                    }

                    try {
                      sourceId = abhaRegistration.sourceId;
                    } catch (e) {
                      debugPrint("Error reading sourceId: $e");
                    }

                    // RCH fields
                    try {
                      stateCodeRch = abhaRegistration.stateCodeRch;
                      districtCodeRch = abhaRegistration.districtCodeRch;
                      healthblockCodeRch = abhaRegistration.healthblockCodeRch;
                      healthfacilityCodeRch =
                          abhaRegistration.healthfacilityCodeRch;
                      healthsubfacilityCodeRch =
                          abhaRegistration.healthsubfacilityCodeRch;
                      villageCodeRch = abhaRegistration.villageCodeRch;
                    } catch (e) {
                      debugPrint("Error reading RCH codes: $e");
                    }

                    // Example of database call (simulate mydb.getEcId_new)
                    List<String> recordsList = await db.getEcIdNew(
                      registrationNo.toString(),
                    );
                    String? ecNo1;
                    String? id;

                    if (recordsList.isNotEmpty) {
                      ecNo1 = recordsList[0];
                      id = recordsList[1];
                    }

                    debugPrint(
                      'EC No: $ecNo1 | ID: $id | Name: $namePw | ABHA ID: $healthIdNumber',
                    );

                    try {
                      await db.insertHealthIdFTDData(
                        name: '',
                        gender: '',
                        healthIdNumber: healthIdNumber.toString(),
                        dob: '',
                        stateCode: '',
                        districtCode: '',
                        healthId: healthId.toString(),
                        mobileNo: '',
                        createdExisting: '',
                        registrationNo: registrationNo.toString(),
                        rchId: registrationNo.toString(),
                        mobileId: ecNo1.toString(),
                        consentDate: createdOn.toString(),
                        createdOn: createdOn.toString(),
                        nameMatchScore: nameMatchScoreAsAbha.toString(),
                        internalId: id.toString(),
                        linkStatus: '1',
                        linkMessage: 'Success',
                        isConsentGiven: isConsentGiven.toString(),
                        nameAsRch: namePw.toString(),
                        addressAsRch: address.toString(),
                        dobAsRch: birthDate.toString(),
                        stateCodeRch: stateCodeRch.toString(),
                        districtCodeRch: districtCodeRch.toString(),
                        healthblockCodeRch: healthblockCodeRch.toString(),
                        healthfacilityCodeRch: healthfacilityCodeRch.toString(),
                        healthsubfacilityCodeRch: healthsubfacilityCodeRch
                            .toString(),
                        villageCodeRch: villageCodeRch.toString(),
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
                // morePages = false;
                errorAbhaList = data.message!.msg;
              }
            } else if (response.statusCode == 500 ||
                response.statusCode == 522 ||
                response.statusCode == 525) {
              AppUtils.abhaRecallStatus = pageIndex - 1;
              CommonDialogBox.showAlertDialog(
                message: 'Facing connection issue',
              );
            } else if (response.statusCode == 401) {
              CommonDialogBox.showAlertDialog(
                message: "Session expired. Please login again.",
              );
              AppUtils.abhaRecallStatus = pageIndex - 1;
              errorAbhaList = "401";
              return;
            } else {
              AppUtils.abhaRecallStatus = pageIndex - 1;
              // morePages = false;
              errorAbhaList = "Error ${response.statusCode}";
            }
          } catch (e, stack) {
            AppLogger.d('exception: $e');
            AppLogger.d('stack: $stack');
            AppUtils.abhaRecallStatus = pageIndex - 1;
            // morePages = false;
            errorAbhaList = e.toString();
          }
        } while (pageIndex <= pageSizeCount);

        // update DB status if success
        if (errorAbhaList == null || errorAbhaList == "No Data Found") {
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

      // errorMessage = e.toString();
    }
    innerCount = 1;
    onProgress(1);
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
}
