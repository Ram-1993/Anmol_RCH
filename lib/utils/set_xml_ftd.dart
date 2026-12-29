import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/request_pojo.dart';
import '../models/set_ftd_req_pojo.dart';
import 'aes_util.dart';
import 'app_utils.dart';
import 'common_dialog_box.dart';

class SetXmlFTD {
  final DioClient dioClient;
  final AppDatabase db;
  String apiStatusCode = "1";
  String apiStatusMessage = "Success";

  // String apiEndPoint = "";
  String messageSetXmlFTD = "";

  SetXmlFTD({required this.dioClient, required this.db}) {
    // dioClient.dio.connectTimeout = const Duration(seconds: 60);
    // dioClient.dio.options.receiveTimeout = const Duration(seconds: 60);
  }

  Future<void> execute({
    required String healthSubFacilityCode,
    required String villageCode,
    required int hitCount,
    required String apiStatusCodeArg,
    required String apiStatusMessageArg,
    required int mobileNo,
    required int healthFacilityCode,
    required int talukaCode,
    required int districtCode,
    required int healthBlockCode,
    required int stateCode,
    required int typeId,
  }) async {
    apiStatusCode = apiStatusCodeArg;
    apiStatusMessage = apiStatusMessageArg == "Success"
        ? apiStatusMessageArg
        : "$villageCode : $apiStatusMessageArg";

    // TODO: Replace these with actual device info and storage values
    String imeiCode = "";
    String macAddress = await AppUtils.getMacAddress();
    String ipAddress = await AppUtils.getIPAddress();
    String appVersion = await AppUtils.getAppVersionForMobileId();
    String ftdStartTime = "";
    String ftdEndTime = "";
    String healthProviderId = "";
    String healthProviderType = "";

    final int timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          SetFtdReqPojo(
            healthProviderId: 'subid',
            healthProviderType: typeId.toString(),
            mobileNo: mobileNo.toString(),
            stateCode: stateCode.toString(),
            districtCode: districtCode.toString(),
            talukaCode: talukaCode.toString(),
            healthBlockCode: healthBlockCode.toString(),
            healthFacilityCode: healthFacilityCode.toString(),
            healthSubfacilityCode: healthSubFacilityCode.toString(),
            villageCode: villageCode,
            imeiCode: imeiCode,
            macAddress: macAddress,
            ipAddress: ipAddress,
            apkVersion: appVersion,
            endTime: '',
            hitCount: hitCount.toString(),
            apiStatusCode: apiStatusCode,
            apiStatusMessage: apiStatusMessage,
            apiEndPoint: '${dotenv.env['FTD']}',
          ),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    final String keel = AESUtil.generateInput(
      timeMillis.toString(),
      requestBody.toString(),
    );
    final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
    final requestPojo = RequestPojo(keel: keel, deel: deel);

    try {
      Response response = await dioClient.dio.post(
        '${dotenv.env['FTD']}',
        // or GlobalVariable.getNapixUrl() + AppUtils.ftd
        data: requestPojo,
      );
      dioClient.dio.options.headers = {
        'Content-Type': 'application/json',
        'Connection': 'close',
      };
      if (response.statusCode == 200) {
        final apiResponse = response.data;

        if (apiResponse != null && apiResponse is Map) {
          String statusCode = apiResponse['statusCode'] ?? "0";

          if (statusCode == "200") {
            Map<String, dynamic> data = apiResponse['data'] ?? {};
            messageSetXmlFTD = data['message'] ?? "Success";
          } else {
            messageSetXmlFTD = "Exception";
          }
        } else {
          messageSetXmlFTD = "Exception";
        }
      } else if ([500, 522, 525].contains(response.statusCode)) {
        CommonDialogBox.showAlertDialog(
          message: "Facing connection issue. Please try again.",
        );
      } else {
        messageSetXmlFTD = "Exception";
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error in SetXmlFTD Dio call: $e");
      }
      messageSetXmlFTD = "Exception";
    }
  }
}
