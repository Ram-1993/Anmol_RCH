import 'dart:convert';
import 'package:anmol/models/get_nhm_response_pojo.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_nhm_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/BaseApiHelper.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';

class NhmService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  String? errorMessage;
  final BaseApiHelper apiHelper;

  NhmService(this.dioClient, this.db): apiHelper = BaseApiHelper(dioClient);

  @override
  String get name => "GET_NHM_DETAIL";

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    // NHM API usually has no inner loop, so just one call
    await fetchNhmDetails();
    innerCount = 1;
    onProgress(1);
  }

  /// Fetch NHM details from API
  Future<void> fetchNhmDetails() async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetNHMPojo(
            anmId: anmId,
            stateCode: stateCode,
            timeStamp: '',
          ).toJson(),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    // AppLogger.d('Decrypted::DAT_AAAGetNHMPojo ${GetNHMPojo(anmId: anmId, stateCode: stateCode, timeStamp: '').toJson()}', tag: 'request_test1');

    dioClient.dio.options.headers = {
      'Content-Type': 'application/json',
      'Connection': 'close',
    };
    final response = await dioClient.dio.post(
      '${dotenv.env['GET_NHM_DETAIL']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    AppLogger.d('Decrypted::DATA1 ${response.data}', tag: name);
    final decryptedResponse = AESUtil.getDecryptString(response.data['response']);

    if (response.statusCode == 200) {
      if (kDebugMode) {
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['GET_NHM_DETAIL']!,
            envelope: '',
            id: '',
            pwd: '',
            requestData: requestBody.toString(),
            responseData1: decryptedResponse,
          );
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing Village: $e');
            print('Stack:nhm $stack');
          }
        }
      }
      AppLogger.d('Decrypted:: $decryptedResponse', tag: name);

      final jsonData = jsonDecode(decryptedResponse);

      final nhmResponsePojo = GetNhmResponsePojo.fromJson(jsonData);

      AppLogger.d('Decrypted::test $nhmResponsePojo', tag: name);

      if (nhmResponsePojo.statusCode == '200') {
        try {
          if (kDebugMode) {
            try {
              db.insertServerResponse(
                url: dotenv.env['API_BASE_URL']! + dotenv.env['VILLAGE']!,
                envelope: '',
                id: '',
                pwd: '',
                requestData: requestBody.toString(),
                responseData1: decryptedResponse,
              );
            } catch (e, stack) {
              if (kDebugMode) {
                print('Error parsing Village: $e');
                print(stack);
              }
            }
          }
          final nhmDataList = nhmResponsePojo.data;

          // if (nhmDataList != null && nhmDataList.isNotEmpty) {

          final nhmDetail = NhmDetail(
            stateCode: nhmDataList.first.stateCode,
            StateName: nhmDataList.first.StateName,
            districtCode: nhmDataList.first.districtCode,
            districtNameEng: nhmDataList.first.districtNameEng,
            District_MDDSCode: nhmDataList.first.District_MDDSCode,
            Rural_Urban: nhmDataList.first.Rural_Urban,
            HealthBlock_Code: nhmDataList.first.HealthBlock_Code,
            Block_Name_E: nhmDataList.first.Block_Name_E,
            HealthFacility_Type: nhmDataList.first.HealthFacility_Type,
            HealthFacilty_Code: nhmDataList.first.HealthBlock_Code,
            PHC_NAME: nhmDataList.first.PHC_NAME,
            Taluka_Code: nhmDataList.first.Taluka_Code,
            Taluka_Name: nhmDataList.first.Taluka_Name,
            HealthSubFacility_Code: nhmDataList.first.HealthSubFacility_Code,
            SUBPHC_NAME_E: nhmDataList.first.SUBPHC_NAME_E,
            Village_Code: nhmDataList.first.Village_Code,
            Village_Name: nhmDataList.first.Village_Name,
            Name: nhmDataList.first.Name,
            Contact_No: nhmDataList.first.Contact_No,
            Aadhaar_No: nhmDataList.first.Aadhaar_No,
            HealthSubFacilityMapped: nhmDataList.first.HealthSubFacilityMapped,
            TotalVillageMapped: nhmDataList.first.TotalVillageMapped,
            type_id: nhmDataList.first.type_id,
            HPRID: nhmDataList.first.HPRID,
            Gender: nhmDataList.first.Gender,
          );

          // ✅ Use a transaction for safety
          await db.transaction(() async {
            await db.clearAnmDetails();
            await db.insertAnmDetails(nhmDetail, anmId);
          });
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing NHM details: $e');
            print('Stack: $stack');
          }
        }
      } else {
        errorMessage = nhmResponsePojo.message;
        AppLogger.e('Error:Message $errorMessage', tag: name);
      }
    } else if (response.statusCode == 500 ||
        response.statusCode == 522 ||
        response.statusCode == 525) {
      CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
    } else {
      errorMessage =
          'Server down'; // Equivalent of getString(R.string.server_down)
      CommonDialogBox.showAlertDialog(message: errorMessage!);
    }

    if (errorMessage != null && errorMessage!.isNotEmpty) {
      db.deleteAllVillages();
      CommonDialogBox.showAlertDialog(message: errorMessage!);
    } else {
      final List<AshaDetsNicData> villageDetails = await db.getVillageDetails();

      if (villageDetails.isNotEmpty) {
        final firstRow = villageDetails.first;
        final anmName = (firstRow.name as String?)?.trim() ?? '-';
        final blockCode = (firstRow.healthBlockCode as String?)?.trim() ?? '';

        if (anmName.isEmpty || blockCode.isEmpty) {
          CommonDialogBox.showAlertDialog(
            message: 'Some error message here',
          ); // replace with localized string
          await db.deleteNHMRecords();
        }
      }
    }
  }
}
