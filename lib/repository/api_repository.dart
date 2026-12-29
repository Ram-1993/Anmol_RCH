// import 'dart:convert';
//
// import 'package:anmol/models/get_village_detail_response_pojo.dart' hide AshaDetail;
//
// import 'package:anmol/utils/aes_util.dart';
// import 'package:dio/dio.dart';
// import 'package:drift/drift.dart';
// import 'package:flutter/foundation.dart';
//
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../ApiClient/dio_client.dart';
// import '../db_helper/app_database.dart';
// import '../models/get_nhm_response_pojo.dart';
// import '../utils/app_logger.dart';
//
// import '../utils/request_type.dart';
//
//
// class ApiRepository {
//   final DioClient _dioClient;
//   final AppDatabase _db;
//   final Ref ref;
//
//   ApiRepository(this._dioClient, this._db, this.ref);
//
//   AppDatabase get db => _db;
//
//   Future<void> makeRequest(
//       RequestType type,
//       Map<String, dynamic> data,
//       int step,
//       ) async {
//     AppLogger.d('➡️ Request:data $data');
//
//     // Save request log
//     final id = await _db.into(_db.apiLogs).insert(
//       ApiLogsCompanion.insert(
//         requestType: type.name,
//         requestBody: data.toString(),
//         step: step,
//       ),
//     );
//
//     try {
//       // ✅ use dio from DioClient (with interceptors already applied)
//       final response = await _dioClient.dio.post(
//         _mapTypeToEndpoint(type),
//         data: data,
//         options: Options(
//           contentType: Headers.jsonContentType,
//           sendTimeout: const Duration(seconds: 60),
//           receiveTimeout: const Duration(seconds: 60),
//         ),
//       );
//
//       AppLogger.d('Response:: ${response.data}');
//
//       // decrypt
//       final decryptedResponse =
//       AESUtil.getDecryptString(response.data['response']);
//       AppLogger.d('Decrypted:: $decryptedResponse');
//
//       // update DB log
//       await (_db.update(_db.apiLogs)..where((tbl) => tbl.id.equals(id))).write(
//         ApiLogsCompanion(
//           responseBody: Value(decryptedResponse),
//           status: const Value("SUCCESS"),
//         ),
//       );
//
//       final jsonData = jsonDecode(decryptedResponse);
//
//       // ✅ now handle based on type
//       switch (type) {
//         case RequestType.GET_NHM_DETAIL:
//           final json = jsonData['data'][0];
//           final nhmDetail = NhmDetail(
//             stateCode: int.tryParse(json['State_Code'].toString()) ?? 0,
//             stateName: json["StateName"],
//             districtCode: json["District_Code"],
//             districtName: json["DIST_NAME_ENG"],
//             districtMddsCode:
//             int.tryParse(json["District_MDDSCode"].toString()) ?? 0,
//             ruralUrban: json["Rural_Urban"],
//             healthBlockCode: json["HealthBlock_Code"],
//             blockName: json["Block_Name_E"],
//             healthFacilityType: json["HealthFacility_Type"],
//             healthFacilityCode: json["HealthFacilty_Code"],
//             phcName: json["PHC_NAME"],
//             talukaCode: json["Taluka_Code"],
//             talukaName: json["Taluka_Name"],
//             healthSubFacilityCode: json["HealthSubFacility_Code"],
//             subPhcName: json["SUBPHC_NAME_E"],
//             villageCode: json["Village_Code"],
//             villageName: json["Village_Name"],
//             name: json["Name"],
//             contactNo: json["Contact_No"],
//             aadhaarNo: json["Aadhaar_No"].toString(),
//             healthSubFacilityMapped: json["HealthSubFacilityMapped"],
//             totalVillageMapped: json["TotalVillageMapped"],
//             typeId: json["type_id"],
//             hprId: json["HPRID"].toString(),
//             gender: json["Gender"].toString(),
//           );
//           await _db.clearAnmDetails();
//           await _db.insertAnmDetails(nhmDetail);
//           break;
//
//         case RequestType.GET_VILLAGE_DETAILS:
//           final data = jsonData['data'];
//           final ashaList = (data["Asha_Detail"] as List)
//               .map((e) => AshaDetail.fromJson(e))
//               .toList();
//           await db.insertAshaDetails(ashaList);
//
//           final villageList = (data["Village_Detail"] as List)
//               .map((e) => VillageDetail.fromJson(e))
//               .toList();
//
//           final villageCompanion = villageList.map((v) {
//             return VillageDetsCompanion.insert(
//               districtCode: safeString(v.districtCode),
//               districtName: safeString(v.districtName),
//               talukaCode: safeString(v.tCode),
//               talukaName: safeString(v.talukaName),
//               blockCode: safeString(v.blockCode),
//               blockName: safeString(v.blockName),
//               healthFacilityCode: safeString(v.healthFacilityCode),
//               facilityName: safeString(v.facilityName),
//               subCenterCode: safeString(v.subCentreId),
//               subCenterName: safeString(v.subCentreName),
//               villageCode: safeString(v.villageCode),
//               villageName: safeString(v.villageName),
//             );
//           }).toList();
//
//           await db.insertMultipleVillageDetails(villageCompanion);
//           break;
//         case RequestType.GET_ANM_MAPPED_WITH_SUBCENTRE:
//
//           break;
//
//         case RequestType.GET_VILLAGEWISE_RECORD:
//
//           break;
//
//         default:
//           return;
//       }
//     } catch (e) {
//       await (_db.update(_db.apiLogs)..where((tbl) => tbl.id.equals(id))).write(
//         const ApiLogsCompanion(status: Value("FAILED")),
//       );
//       rethrow;
//     }
//   }
//
//   Value<String> safeString(String? val) => Value(val ?? '');
//
//   String _mapTypeToEndpoint(RequestType type) {
//     final endpoints = {
//       for (var value in RequestType.values) value: dotenv.env[value.name] ?? '',
//     };
//     final endpoint = endpoints[type];
//     if (endpoint == null || endpoint.isEmpty) {
//       throw Exception('Endpoint not found in .env for $type');
//     }
//     return endpoint;
//   }
//
//
// }
//
//
//
