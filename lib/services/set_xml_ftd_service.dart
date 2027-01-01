import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../sync/base_service.dart';
import '../utils/app_logger.dart';
import '../utils/set_xml_ftd.dart';

/// Last step of the chain (Java: SetXmlFTD AsyncTask).
/// Sends the FTD record once every previous API has finished successfully.
class SetXmlFtdService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  SetXmlFtdService(this.dioClient, this.db);

  @override
  String get name => "SET_FTD";

  @override
  int innerCount = 0;

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    try {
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
        hitCount: 1,
        apiStatusCodeArg: '1',
        // Java success flow sends "1" / "Success"
        apiStatusMessageArg: 'Success',
        mobileNo: mobileNo,
        healthFacilityCode: healthFacilityCode,
        talukaCode: talukaCode,
        districtCode: districtCode,
        healthBlockCode: healthBlockCode,
        stateCode: stateCode,
        typeId: typeId,
      );

      innerCount = 1;
      await onProgress(1);
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);
      rethrow; // fail the step so the coordinator stops and can resume
    }
  }

  @override
  void cancel() {}
}
