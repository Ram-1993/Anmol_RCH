import 'dart:convert';


import 'package:anmol/models/request_pojo.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../db_helper/database_instance.dart';
import '../models/get_anm_auth_res_pojo.dart';
import '../models/response_decrypted.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/request_type.dart';




final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref);
});

class UserRepository {
  final db = DatabaseInstance.instance.db;
  final Ref ref;

  UserRepository(this.ref);

  Future<List<StateData>> getAllStates() async {
    return (db.select(db.state)
      ..orderBy([
            (t) =>
            OrderingTerm(expression: t.stateNameEn, mode: OrderingMode.asc),
      ]))
        .get();
  }

  /// Insert a new response
  Future<int> insertResponse({
    required String url,
    required String soapaction,
    required String id,
    required String pwd,
    required String xmlData,
    required String response,
    required String syncTime,
  }) async {
    return await db
        .into(db.responseData)
        .insert(
      ResponseDataCompanion(
        url: Value(url),
        soapaction: Value(soapaction),
        id: Value(id),
        pwd: Value(pwd),
        xmlData: Value(xmlData),
        response: Value(response),
        syncTime: Value(syncTime),
      ),
    );
  }

  //getHealthProviderMobile
  Future<GetAnmAuthResPojo> getHealthProviderMobile(RequestPojo requestPojo,
      RequestType requestType) async {
    final dio = DioClient(ref, requestType).dio;

    try {
      final response = await dio.post('${dotenv.env['GET_HEALTH_PROVIDER_MOBILE_NO']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      // Step 1: Basic response check
      if (response.statusCode == 200 &&
          response.data != null &&
          response.data.containsKey('response')) {
        final encryptedResponse = response.data['response'];

        if (encryptedResponse == null || encryptedResponse
            .toString()
            .isEmpty) {
          throw Exception("Encrypted response is null or empty");
        }

        // Step 2: Decrypt
        final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);

        if (decryptedJsonString.isEmpty) {
          throw Exception("Decryption failed or returned empty data");
        }

        // Step 3: Convert decrypted JSON string into Map
        final Map<String, dynamic> responseData = jsonDecode(
          decryptedJsonString,
        );

        AppLogger.d("Decrypted Data: $responseData", tag: 'user_repository');

        if (!kReleaseMode) {
          try {
            await insertResponse(
              url: 'gethealthprovider_mobileno',
              soapaction: '',
              id: '',
              pwd: '',
              xmlData: jsonEncode(requestPojo),
              response: jsonEncode(encryptedResponse),
              syncTime: DateTime.now().toIso8601String(),
            );
          } catch (e) {
            AppLogger.d('DB insert failed: $e');
          }
        }

        // Step 4: Convert Map to GetAnmAuthResPojo
        return GetAnmAuthResPojo.fromJson(responseData);
      } else {
        throw Exception(
          "API Error: ${response.statusCode} or missing 'response' key",
        );
      }
    } catch (e) {
      throw Exception("API error: ${e.toString()}");
    }
  }

  // OTP generate
  Future<ResponseDecrypted?> generateMobileOtp(RequestPojo requestPojo,
      String selectedStateCode,
      RequestType requestType,) async {
    final dio = DioClient(ref, requestType).dio;

    // final tokenManager = ref.read(tokenManagerProvider);
    // final token = await tokenManager.getValidToken(requestType);

    // final token = await AppUtils.getBearerToken();

    dio.options.headers = {
      // 'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
      'StateCode': selectedStateCode,
    };

    try {
      final response = await dio.post('${dotenv.env['GENERATE_OTP']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data.containsKey('response')) {
        AppLogger.d('✅ Success: generate OTP ${response.data}');

        // final encryptedResponse = response.data['response'];
        //
        // if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
        //   throw Exception("Encrypted response is null or empty");
        // }
        // // Step 2: Decrypt
        // final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);
        //
        // if (decryptedJsonString.isEmpty) {
        //   throw Exception("Decryption failed or returned empty data");
        // }
        //
        // // Step 3: Convert decrypted JSON string into Map
        // final Map<String, dynamic> responseData = jsonDecode(
        //   decryptedJsonString,
        // );
        //
        // AppLogger.d("Decrypted Data:otp $responseData");
        //
        // // Step 4: Convert Map to GetAnmAuthResPojo
        return ResponseDecrypted.fromJson(response.data);
      } else {
        AppLogger.e('❌ Error Status Code: ${response.statusCode}');
      }
    } catch (e) {
      AppLogger.e('❌ Dio Exception: $e');
    }

    return null;
  }

  //OTP verify
  Future<ResponseDecrypted?> verifyMobileOtp(RequestPojo requestPojo,
      String selectedStateCode,
      RequestType requestType) async {
    final dio = DioClient(ref, requestType).dio;
    // final token = await AppUtils.getBearerToken();

    dio.options.headers = {
      // 'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
      'StateCode': selectedStateCode,
    };

    try {
      final response = await dio.post(
        '${dotenv.env['VERIFY_OTP']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data.containsKey('response')) {
        AppLogger.d('✅ Success: verify OTP ${response.data}');


        return ResponseDecrypted.fromJson(response.data);
      } else {
        AppLogger.e('❌ Error Status Code: ${response.statusCode}');
      }
    } catch (e) {
      AppLogger.e('❌ Dio Exception: $e');
    }

    return null;
  }

  // ANMHierarchy

  // Future<ResponseDecrypted?> anmHierarchy(RequestPojo requestPojo,
  //     String selectedStateCode,
  //     RequestType requestType,) async {
  //   final dio = DioClient(ref, requestType).dio;
  //   final token = await AppUtils.getBearerToken();
  //
  //   // 'StateCode': selectedStateCode,
  //   dio.options.headers = {
  //     'Authorization': 'Bearer $token',
  //     'Content-Type': 'application/json',
  //     'Connection': 'close',
  //   };
  //
  //   try {
  //     final response = await dio.post(
  //       '${dotenv.env['API_BASE_URL']}${dotenv.env['GET_NHM_DETAIL']}',
  //       data: requestPojo.toJson(),
  //       options: Options(
  //         contentType: Headers.jsonContentType,
  //         sendTimeout: const Duration(seconds: 60),
  //         receiveTimeout: const Duration(seconds: 60),
  //       ),
  //     );
  //
  //     if (response.statusCode == 200 &&
  //         response.data != null &&
  //         response.data.containsKey('response')) {
  //       AppLogger.d('✅ Success: GET_NHM_DETAIL ${response.data}');
  //
  //       // final encryptedResponse = response.data['response'];
  //       //
  //       // if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
  //       //   throw Exception("Encrypted response is null or empty");
  //       // }
  //       // // Step 2: Decrypt
  //       // final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);
  //       //
  //       // if (decryptedJsonString.isEmpty) {
  //       //   throw Exception("Decryption failed or returned empty data");
  //       // }
  //       //
  //       // // Step 3: Convert decrypted JSON string into Map
  //       // final Map<String, dynamic> responseData = jsonDecode(
  //       //   decryptedJsonString,
  //       // );
  //       //
  //       // AppLogger.d("Decrypted Data:otp $responseData");
  //       //
  //       // // Step 4: Convert Map to GetAnmAuthResPojo
  //       return ResponseDecrypted.fromJson(response.data);
  //     } else {
  //       AppLogger.e('❌ Error Status Code: ${response.statusCode}');
  //     }
  //   } catch (e) {
  //     AppLogger.e('❌ Dio Exception: $e');
  //   }
  //
  //   return null;
  // }

  // final apiServiceProvider = Provider<ApiService>((ref) {
  //   return ApiService(ref);
  // });





  // Future<void> startSyncProcess({required int startFromStep}) async {
  //   final totalSteps = 4;
  //
  //   final sharedData = {
  //     "anmId": await MySecurePreferences.readString('AnmId'),
  //     "stateCode": await MySecurePreferences.readString('selectedStateCode'),
  //   };
  //   for (int step = startFromStep; step < totalSteps; step++) {
  //     try {
  //       // final request = buildRequest(step, params);
  //       final request = SyncRequestFactory.build(step, sharedData);
  //       // final decryptedRequest = AESUtil.getDecryptString(request.toString());
  //       // // final decryptedResponse = AESUtil.getDecryptString(response);
  //       // AppLogger.d('Request:01 $decryptedRequest');
  //
  //       final response = await _apiCall(request.toMap(), _mapStepToRequestType(step));
  //
  //       AppLogger.d('Response:1 $response');
  //       // Save request & response encrypted
  //       // await _saveApiLog(
  //       //     step, jsonEncode(request.toMap()), jsonEncode(response));
  //
  //       // Update in-memory params for next step
  //       // updateParamsFromResponse(step, response, params);
  //
  //       updateSharedData(step, sharedData, response);
  //
  //       // Save step progress
  //       await SyncState.saveProgress(step: step + 1, totalSteps: totalSteps);
  //     } catch (e) {
  //       AppLogger.e('Steps:- $step');
  //
  //       AppLogger.e("Error at step $step: $e");
  //       break; // stop, resume later
  //     }
  //   }
  // }

  // void updateSharedData(int step,
  //     Map<String, dynamic> sharedData,
  //     Map<String, dynamic> response) {
  //   // Merge all response keys
  //   sharedData.addAll(response);
  //
  //   // Optionally extract specific fields per step
  //   switch (step) {
  //     case 0:
  //       if (response.containsKey("districtCode")) {
  //         sharedData["districtCode"] = response["districtCode"];
  //       }
  //       break;
  //     case 1:
  //       if (response.containsKey("blockCode")) {
  //         sharedData["blockCode"] = response["blockCode"];
  //       }
  //       break;
  //   // Add more per step
  //   }
  // }


  // Future<void> _saveApiLog(int step, String request, String response) async {
  //   await db
  //       .into(db.apiLogs)
  //       .insert(
  //     ApiLogsCompanion.insert(
  //         step: step,
  //         request: request,
  //         response: response, requestType: '', requestBody: ''),
  //   );
  // }

  // RequestPojo buildRequest(int step, SyncRequest params) {
  //   final timeMillis = DateTime
  //       .now()
  //       .millisecondsSinceEpoch;
  //
  //   switch (step) {
  //     case 0: // GET_NHM_DETAIL
  //       return RequestPojo(
  //         keel: AESUtil.generateInput(
  //           timeMillis.toString(),
  //           jsonEncode(
  //             GetNHMPojo(
  //                 anmId: params.,
  //                 stateCode: params.stateCode,
  //                 timeStamp: ''
  //             ).toJson(),
  //           ),
  //         ),
  //         deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //       );
  //
  //     case 1: //GET_VILLAGE_DETAILS
  //       return RequestPojo(
  //         keel: AESUtil.generateInput(
  //           timeMillis.toString(),
  //           jsonEncode(
  //             GetVillageDetailsPojo(
  //               anmId: params.anmId,
  //               stateId: params.stateCode,
  //               timeStamp: '',
  //             ).toJson(),
  //           ),
  //         ),
  //         deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //       );
  //
  //     case 2: //GET_ANM_MAPPED_WITH_SUBCENTRE
  //       return RequestPojo(
  //         keel: AESUtil.generateInput(
  //           timeMillis.toString(),
  //           jsonEncode(
  //             GetUrbanVillageDetailsPojo(
  //               anmId: params.anmId,
  //               stateId: params.stateCode,
  //             ).toJson(),
  //           ),
  //         ),
  //         deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //       );
  //
  //     case 3: //GET_VILLAGEWISE_RECORD
  //       return RequestPojo(
  //         keel: AESUtil.generateInput(
  //           timeMillis.toString(),
  //           jsonEncode(
  //             GetVillageWiseRecordPojo(
  //               anmId: params.anmId,
  //               stateCode: params.stateCode,
  //               districtCode: params.districtCode,
  //               healthBlockCode: params.healthBlockCode,
  //               healthFacilityCode: params.healthFacilityCode,
  //               healthSubfacilityCode: params.healthSubfacilityCode,
  //               villageCode: params.villageCode,
  //             ).toJson(),
  //           ),
  //         ),
  //         deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //       );
  //
  //     default:
  //       throw Exception('Step $step not implemented');
  //   }
  // }

  // void updateParamsFromResponse(int step, dynamic response, SyncRequest params) {
  //   switch (step) {
  //   case 0: // ANMHierarchy
  //   // Example: extract districtCode, healthBlockCode from ANMHierarchy response
  //   params.stateCode = response['State_Code'] ?? '';
  //   params.stateName = response['StateName'] ?? '';
  //   params.district_Code = response['District_Code'] ?? '';
  //   params.dIST_NAME_ENG = response['DIST_NAME_ENG'] ?? '';
  //   params.district_MDDSCode = response['District_MDDSCode'] ?? '';
  //   params.rural_Urban = response['Rural_Urban'] ?? '';
  //   params.healthBlock_Code = response['HealthBlock_Code'] ?? '';
  //   params.block_Name_E = response['Block_Name_E'] ?? '';
  //   params.healthFacility_Type = response['HealthFacility_Type'] ?? '';
  //   params.healthFacilty_Code = response['HealthFacilty_Code'] ?? '';
  //   params.pHC_NAME = response['PHC_NAME'] ?? '';
  //   params.taluka_Code = response['Taluka_Code'] ?? '';
  //   params.taluka_Name = response['Taluka_Name'] ?? '';
  //   params.healthFacilty_Code = response['HealthSubFacility_Code'] ?? '';
  //   params.sUBPHC_NAME_E = response['SUBPHC_NAME_E'] ?? '';
  //   params.village_Code = response['Village_Code'] ?? '';
  //   params.village_Name = response['Village_Name'] ?? '';
  //   params.name = response['Name'] ?? '';
  //   params.contact_No = response['Contact_No'] ?? '';
  //   params.aadhaar_No = response['Aadhaar_No'] ?? '';
  //   params.totalVillageMapped = response['TotalVillageMapped'] ?? '';
  //   params.type_id = response['type_id'] ?? '';
  //   params.Message = response['Message'] ?? '';
  //   params.HPRID = response['HPRID'] ?? '';
  //   params.gender = response['Gender'] ?? '';
  //   break;
  //
  //   case 1: // GET_VILLAGE_DETAILS
  //   // extract villageCode or other fields for step 3
  //   params.villageCode = response['villageCode'] ?? '';
  //   break;
  //
  //   case 2: // GET_ANM_MAPPED_WITH_SUBCENTRE
  //   params.
  //   break;
  //
  //   case 3: //
  //
  //   break;
  //   // Continue for other steps
  //   }
  // }

  // Future<void> startSyncProcess({required int startFromStep}) async {
  //   final totalSteps = 32;
  //   final anmId = await MySecurePreferences.readString('AnmId');
  //   final selectedStateCode = await MySecurePreferences.readString('selectedStateCode');
  //
  //   for (int step = startFromStep; step < totalSteps; step++) {
  //     try {
  //       final int timeMillis = DateTime.now().millisecondsSinceEpoch;
  //       late RequestPojo requestPojo;
  //
  //       if (step == 0) {    // ANMHierarchy
  //         requestPojo = RequestPojo(
  //           keel: AESUtil.generateInput(
  //             timeMillis.toString(),
  //             jsonEncode(GetNHMPojo(
  //               anmId: anmId,
  //               stateCode: selectedStateCode,
  //               timeStamp: '',
  //             ).toJson()),
  //           ),
  //           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //         );
  //       }
  //       else if (step == 1) {   //VillageDetails
  //         requestPojo = RequestPojo(
  //           keel: AESUtil.generateInput(
  //             timeMillis.toString(),
  //             jsonEncode(GetVillageDetailsPojo(
  //               anmId: anmId,
  //               stateId: selectedStateCode,
  //               timeStamp: '',
  //             ).toJson()),
  //           ),
  //           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //         );
  //       }
  //       if (step == 2) {    // getanmmappedwith_subcentre
  //         requestPojo = RequestPojo(
  //           keel: AESUtil.generateInput(
  //             timeMillis.toString(),
  //             jsonEncode(GetUrbanVillageDetailsPojo(
  //               anmId: anmId,
  //               stateId: selectedStateCode,
  //             ).toJson()),
  //           ),
  //           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //         );
  //       }
  //       else if (step == 3) {   //getvillagewiserecord
  //         requestPojo = RequestPojo(
  //           keel: AESUtil.generateInput(
  //             timeMillis.toString(),
  //             jsonEncode(GetVillageWiseRecordPojo(
  //               anmId: anmId,
  //               stateCode: selectedStateCode,
  //               districtCode: '',
  //               healthBlockCode: '',
  //               healthFacilityCode: '',
  //               healthSubfacilityCode: '',
  //               villageCode: ''
  //             ).toJson()),
  //           ),
  //           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
  //         );
  //       }
  //       // Add remaining 30 steps here...
  //
  //       final responseResult = await _apiCall(requestPojo, _mapStepToRequestType(step));
  //
  //       // await _saveApiLog(step, jsonEncode(requestPojo), jsonEncode(responseResult));
  //       await SyncState.saveProgress(step: step + 1, totalSteps: totalSteps);
  //     } catch (e) {
  //       AppLogger.d("Error at step $step: $e");
  //       break;
  //     }
  //   }
  // }

  RequestType _mapStepToRequestType(int step) {
    switch (step) {
      case 0:
        return RequestType.GET_NHM_DETAIL;
      case 1:
        return RequestType.GET_VILLAGE_DETAILS;
      case 2:
        return RequestType.GET_ANM_MAPPED_WITH_SUBCENTRE;
    // Map the rest...
      case 3:
        return RequestType.GET_VILLAGEWISE_RECORD;
      default:
        throw Exception("Step not mapped: $step");
    }
  }

  // String getEndpoint(RequestType type) {
  //   final key = type
  //       .toString()
  //       .split('.')
  //       .last; // e.g., GET_NHM_DETAIL
  //   final endpoint = dotenv.env[key];
  //
  //   if (endpoint == null || endpoint.isEmpty) {
  //     throw Exception("Endpoint not found in .env for $key");
  //   }
  //   return endpoint;
  // }

  /// Main sync process
  // Future<dynamic> _apiCall(Map<String, dynamic> params, RequestType type) async {
  //   final endpoint = getEndpoint(type);
  //
  //   final apiService = ref.read(apiServiceProvider);
  //   final response = await apiService.postRequest(endpoint, type, params);
  //
  //   // Save both request and response to local DB
  //   // await _saveApiLog(request, response);
  //
  //   return response.data;
  // }

// Future<void> _saveApiLog(RequestPojo request, Response response) async {
//   final db = DatabaseInstance.instance.db;
//   await db.insert('api_logs', {
//     'endpoint': request,
//     'method': 'POST',
//     'request_body': request.body.toString(),
//     'request_headers': request.headers.toString(),
//     'status_code': response.statusCode,
//     'response_body': response.data.toString(),
//     'created_at': DateTime.now().toIso8601String(),
//   });
// }
}
