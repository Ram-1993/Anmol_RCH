import 'dart:convert';

import 'package:anmol/models/get_village_detail_response_pojo.dart'
    hide AshaDetail;
import 'package:anmol/utils/aes_util.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db_helper/app_database.dart';
import '../models/get_nhm_response_pojo.dart';
import '../utils/app_logger.dart';
import '../utils/app_utils.dart';
import '../utils/request_type.dart';
import '../utils/token_service.dart';

class ApiRepository {
  final Dio _dio;
  final AppDatabase _db;
  final Ref ref;

  ApiRepository(this._dio, this._db, this.ref);

  AppDatabase get db => _db;

  // ApiRepository(this._dio, this._db);

  Future<void> makeRequest(
    RequestType type,
    Map<String, dynamic> data,
    int step,
  ) async {
    // final encryptedRequest = AESUtil.getDeelHashKey(jsonEncode(data));
    AppLogger.d('➡️ Request:data $data');
    AppLogger.d('➡️ Request:data1 ${jsonEncode(data)}');
    // Save request in DB
    final id = await _db
        .into(_db.apiLogs)
        .insert(
          ApiLogsCompanion.insert(
            requestType: type.name,
            requestBody: data.toString(),
            step: step,
          ),
        );

    // final token = await AppUtils.getBearerToken();
    _dio.interceptors.clear();
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          AppLogger.d('➡️ REQUEST');
          AppLogger.d('URL: ${options.uri}');
          AppLogger.d('METHOD: ${options.method}');
          AppLogger.d('HEADERS: ${options.headers}');
          AppLogger.d('BODY: ${options.data}');
          final tokenManager = ref.read(tokenManagerProvider);
          final token = await tokenManager.getValidToken(type);
          AppLogger.d('Token::: $token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
            options.headers['Content-Type'] = 'application/json';
            options.headers['Connection'] = 'close';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.d('✅ RESPONSE');
          AppLogger.d('STATUS CODE: ${response.statusCode}');
          AppLogger.d('DATA: ${response.data}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          AppLogger.d('❌ ERROR');
          AppLogger.d('Response: ${e.response}');
          AppLogger.d('ResponseOption: ${e.requestOptions}');
          AppLogger.d('MESSAGE: ${e.message}');
          AppLogger.d('TYPE: ${e.type}');
          AppLogger.d('RESPONSE: ${e.response}');
          return handler.next(e);
        },
      ),
    );
    // _dio.options.headers = {
    //   'Authorization': 'Bearer $token',
    //   'Content-Type': 'application/json',
    //   'Connection': 'close',
    // };

    try {
      final response = await _dio.post(
        "${dotenv.env['API_BASE_URL']}${_mapTypeToEndpoint(type)}",
        data: data,
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      // AppLogger.d('Response::0 ${response.data}');
      AppLogger.d('Response::1 ${response.data['response']}');
      AppLogger.d('Response::type $type');
      final decryptedResponse = AESUtil.getDecryptString(
        response.data['response'],
      );

      // final dataOne = AESUtil.getDecryptString(decryptedResponse);
      AppLogger.d('Response::dataOne $decryptedResponse');
      if (kDebugMode) {
        // Update DB   and store in debug mode
        await (_db.update(
          _db.apiLogs,
        )..where((tbl) => tbl.id.equals(id))).write(
          ApiLogsCompanion(
            responseBody: Value(decryptedResponse),
            status: const Value("SUCCESS"),
          ),
        );
      }

      final jsonData = jsonDecode(decryptedResponse);

      switch (type) {
        case RequestType.GET_NHM_DETAIL:
          // Clear old records before inserting
          final json = jsonData['data'][0];
          AppLogger.e('Data::11 $json');

          await _db.clearAnmDetails();
          // Insert record
          final nhmDetail = NhmDetail(
            stateCode: json['State_Code'] == null
                ? 0
                : int.tryParse(json['State_Code'].toString()) ?? 0,
            stateName: json["StateName"],
            districtCode: json["District_Code"],
            districtName: json["DIST_NAME_ENG"],
            districtMddsCode:
                int.tryParse(json["District_MDDSCode"].toString()) ?? 0,
            ruralUrban: json["Rural_Urban"],
            healthBlockCode: json["HealthBlock_Code"],
            blockName: json["Block_Name_E"],
            healthFacilityType: json["HealthFacility_Type"],
            healthFacilityCode: json["HealthFacilty_Code"],
            phcName: json["PHC_NAME"],
            talukaCode: json["Taluka_Code"],
            talukaName: json["Taluka_Name"],
            healthSubFacilityCode: json["HealthSubFacility_Code"],
            subPhcName: json["SUBPHC_NAME_E"],
            villageCode: json["Village_Code"],
            villageName: json["Village_Name"],
            name: json["Name"],
            contactNo: json["Contact_No"],
            aadhaarNo: json["Aadhaar_No"].toString(),
            healthSubFacilityMapped: json["HealthSubFacilityMapped"],
            totalVillageMapped: json["TotalVillageMapped"],
            typeId: json["type_id"],

            hprId: json["HPRID"].toString(),
            gender: json["Gender"].toString(),
          );
          await _db.insertAnmDetails(nhmDetail);

          break;

        case RequestType.GET_VILLAGE_DETAILS:
          final data = jsonData['data'];
          AppLogger.e('Data::11 $json');

          final villageList = data["Village_Detail"] as List;
          final ashaList = data["Asha_Detail"] as List;

          // convert json list -> model list
          final ashaDetailsList = ashaList
              .map((e) => AshaDetail.fromJson(e))
              .toList();

          // insert into db
          await db.insertAshaDetails(ashaDetailsList);

          // for villages
          final villageDetailsList = villageList
              .map((e) => VillageDetail.fromJson(e))
              .toList();

          // convert to companions (since Drift needs them)
          final villageCompanion = villageDetailsList.map((v) {
            return VillageDetsCompanion.insert(
              districtCode: safeString(v.districtCode),
              districtName: safeString(v.districtName),
              talukaCode: safeString(v.tCode),
              talukaName: safeString(v.talukaName),
              blockCode: safeString(v.blockCode),
              blockName: safeString(v.blockName),
              healthFacilityCode: safeString(v.healthFacilityCode),
              facilityName: safeString(v.facilityName),
              subCenterCode: safeString(v.subCentreId),
              subCenterName: safeString(v.subCentreName),
              villageCode: safeString(v.villageCode),
              villageName: safeString(v.villageName),
            );
          }).toList();

          await db.insertMultipleVillageDetails(villageCompanion);

          break;

        // case RequestType.GET_ANM_MAPPED_WITH_SUBCENTRE:
        //
        //
        //   break;

        default:
          return;
      }
    } catch (e) {
      await (_db.update(_db.apiLogs)..where((tbl) => tbl.id.equals(id))).write(
        const ApiLogsCompanion(status: Value("FAILED")),
      );
      rethrow;
    }
  }

  Value<String> safeString(String? val) => Value(val ?? '');

  Value<int> safeInt(int? val) => Value(val ?? 0);

  String _mapTypeToEndpoint(RequestType type) {
    // Create a mapping from enum name to endpoint via .env
    final endpoints = {
      for (var value in RequestType.values) value: dotenv.env[value.name] ?? '',
    };

    final endpoint = endpoints[type];
    if (endpoint == null || endpoint.isEmpty) {
      throw Exception('Endpoint not found in .env for $type');
    }
    return endpoint;
  }

  // String _mapTypeToEndpoint(RequestType type) {
  //   switch (type) {
  //     case RequestType.ANM_AUTH_STATUS: return "auth/login";
  //     case RequestType.fetchUser: return "user/info";
  //     case RequestType.uploadData: return "data/upload";
  //     case RequestType.syncData: return "data/sync";
  //   }
  // }
}
