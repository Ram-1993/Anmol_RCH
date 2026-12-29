import 'package:anmol/utils/sync_params.dart';

import '../abstract/sync_request.dart';
import '../models/get_nhm_pojo.dart';

class SyncRequestFactory {
  static SyncRequest build(int step, Map<String, dynamic> sharedData) {
    switch (step) {
      case 0: // anm hierarchy
        return GetNHMPojo(
          anmId: sharedData["anmId"],
          stateCode: sharedData["stateCode"],
        );
      case 1:
        return GetNHMPojo(
          anmId: sharedData["anmId"],
          stateCode: sharedData["stateCode"],
        ); //  villageDetials
      case 2:
        return SyncParams(
          anmId: sharedData["anmId"],
          stateCode: sharedData["stateCode"],
          aadhaar_No: sharedData["aadhaar_No"],
          block_Name_E: sharedData["block_Name_E"],
          contact_No: sharedData["contact_No"],
          dIST_NAME_ENG: sharedData["dIST_NAME_ENG"],
          district_Code: sharedData["district_Code"],
          district_MDDSCode: sharedData["district_MDDSCode"],
          gender: sharedData["gender"],
          healthBlock_Code: sharedData["stateCode"],
        );

      // More cases for other steps
      default:
        throw Exception("No request mapping for step $step");
    }
  }
}
