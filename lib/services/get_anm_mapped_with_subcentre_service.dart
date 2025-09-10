import 'dart:convert';
import 'package:anmol/models/get_urban_village_details_pojo.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_village_detail_response_pojo.dart' hide AshaDetail;
import '../models/get_village_details_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';

class GetAnmMappedWithSubCentreService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetAnmMappedWithSubCentreService(this.dioClient, this.db);

  @override
  String get name => "GET_ANM_MAPPED_WITH_SUBCENTRE";

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    // NHM API usually has no inner loop, so just one call
    await fetchAnmMappedWithSubCentre();
    innerCount = 1;
    onProgress(1);
  }

  /// Fetch NHM details from API
  Future<void> fetchAnmMappedWithSubCentre() async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetUrbanVillageDetailsPojo(
            anmId: anmId,
            stateId: stateCode,
           ).toJson(),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    dioClient.dio.options.headers = {
      'Content-Type': 'application/json',
      'Connection': 'close',
    };
    final response = await dioClient.dio.post(
      '${dotenv.env['GET_ANM_MAPPED_WITH_SUBCENTRE']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    AppLogger.d('Decrypted::DATA3 $response',tag: name);
    final decryptedResponse = AESUtil.getDecryptString(
      response.data['response'],
    );
    AppLogger.d('Decrypted:: $decryptedResponse',tag: name);

    final jsonData = jsonDecode(decryptedResponse);

    try {
      final List<dynamic>? dataList = jsonData['data'];

      if (dataList != null && dataList.isNotEmpty) {
        // final json = dataList.first;
        // final ashaList = (json["Asha_Detail"] as List)
        //     .map((e) => AshaDetail.fromJson(e))
        //     .toList();
        // await db.insertAshaDetails(ashaList);
        //
        // final villageList = (json["Village_Detail"] as List)
        //     .map((e) => VillageDetail.fromJson(e))
        //     .toList();
        //
        // final villageCompanion = villageList.map((v) {
        //   return VillageDetsCompanion.insert(
        //     districtCode: safeString(v.districtCode),
        //     districtName: safeString(v.districtName),
        //     talukaCode: safeString(v.tCode),
        //     talukaName: safeString(v.talukaName),
        //     blockCode: safeString(v.blockCode),
        //     blockName: safeString(v.blockName),
        //     healthFacilityCode: safeString(v.healthFacilityCode),
        //     facilityName: safeString(v.facilityName),
        //     subCenterCode: safeString(v.subCentreId),
        //     subCenterName: safeString(v.subCentreName),
        //     villageCode: safeString(v.villageCode),
        //     villageName: safeString(v.villageName),
        //   );
        // }).toList();

        // await db.insertMultipleVillageDetails(villageCompanion);

      } else {
        if (kDebugMode) {
          print('No Village details found in API response.');
        }
      }
    } catch (e, stack) {
      if (kDebugMode) {
        print('Error parsing Village details: $e');
      }
      if (kDebugMode) {
        print(stack);
      }
    }
  }

  Value<String> safeString(String? val) => Value(val ?? '');
}


