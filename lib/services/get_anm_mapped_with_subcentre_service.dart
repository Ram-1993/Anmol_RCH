import 'dart:async';
import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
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

  /// Java runs VillageDetailsForUrban only when VillageDetails asks for it
  /// (it is a condition, not a fixed step). Return false to skip this step.
  final FutureOr<bool> Function()? shouldRun;

  GetAnmMappedWithSubCentreService(this.dioClient, this.db, {this.shouldRun});

  @override
  String get name => 'lb_ma_lvd'.tr();

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    if (shouldRun != null && !(await shouldRun!())) {
      innerCount = 1;
      await onProgress(1); // not needed for this ANM, mark as done
      return;
    }
    // NHM API usually has no inner loop, so just one call
    await fetchAnmMappedWithSubCentre();
    innerCount = 1;
    await onProgress(1);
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
    final decryptedResponse = await AESUtil.decryptAsync(
      response.data['response'],
    );
    AppLogger.d('Decrypted:: $decryptedResponse',tag: name);

    final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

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
      rethrow;
    }
  }

  Value<String> safeString(String? val) => Value(val ?? '');

  @override
  void cancel() {
    // TODO: implement cancel
  }
}


