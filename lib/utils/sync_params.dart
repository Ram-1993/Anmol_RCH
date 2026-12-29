import '../abstract/sync_request.dart';

class SyncParams implements SyncRequest {
  String? anmId;
  String? stateCode;
  String? stateName;
  int? district_Code;
  String? dIST_NAME_ENG;
  int? district_MDDSCode;
  String? rural_Urban;
  int? healthBlock_Code;
  String? block_Name_E;
  int? healthFacility_Type;
  int? healthFacilty_Code;
  String? pHC_NAME;
  String? taluka_Code;
  String? taluka_Name;
  int? healthSubFacility_Code;
  String? sUBPHC_NAME_E;
  int? village_Code;
  String? village_Name;
  String? name;
  String? contact_No;
  int? aadhaar_No;
  int? totalVillageMapped;
  int? type_id;
  String? Message;
  String? HPRID;
  String? gender;


  SyncParams({this.anmId, this.stateCode, this.stateName, this.district_Code,
      this.dIST_NAME_ENG, this.district_MDDSCode, this.rural_Urban,
      this.healthBlock_Code, this.block_Name_E, this.healthFacility_Type,
      this.healthFacilty_Code, this.pHC_NAME, this.taluka_Code,
      this.taluka_Name, this.healthSubFacility_Code, this.sUBPHC_NAME_E,
      this.village_Code, this.village_Name, this.name, this.contact_No,
      this.aadhaar_No, this.totalVillageMapped, this.type_id, this.Message,
      this.HPRID, this.gender});

  @override
  String toString() {
    return 'SyncParams{anmId: $anmId, stateCode: $stateCode, stateName: $stateName, district_Code: $district_Code, dIST_NAME_ENG: $dIST_NAME_ENG, district_MDDSCode: $district_MDDSCode, rural_Urban: $rural_Urban, healthBlock_Code: $healthBlock_Code, block_Name_E: $block_Name_E, healthFacility_Type: $healthFacility_Type, healthFacilty_Code: $healthFacilty_Code, pHC_NAME: $pHC_NAME, taluka_Code: $taluka_Code, taluka_Name: $taluka_Name, healthSubFacility_Code: $healthSubFacility_Code, sUBPHC_NAME_E: $sUBPHC_NAME_E, village_Code: $village_Code, village_Name: $village_Name, name: $name, contact_No: $contact_No, aadhaar_No: $aadhaar_No, totalVillageMapped: $totalVillageMapped, type_id: $type_id, Message: $Message, HPRID: $HPRID, gender: $gender}';
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "stateName": stateName,
      "district_Code": district_Code,
      "dIST_NAME_ENG": dIST_NAME_ENG,
      "district_MDDSCode": district_MDDSCode,
      "rural_Urban": rural_Urban,
      "healthBlock_Code": healthBlock_Code,
      "block_Name_E": block_Name_E,
      "healthFacility_Type": healthFacility_Type,
      "healthFacilty_Code": healthFacilty_Code,
      "pHC_NAME": pHC_NAME,
      "taluka_Code": taluka_Code,
      "taluka_Name": taluka_Name,
      "healthSubFacility_Code": healthSubFacility_Code,
      "sUBPHC_NAME_E": sUBPHC_NAME_E,
      "village_Code": village_Code,
      "village_Name": village_Name,
      "name": name,
      "contact_No": contact_No,
      "aadhaar_No": aadhaar_No,
      "totalVillageMapped": totalVillageMapped,
      "type_id": type_id,
      "Message": Message,
      "HPRID": HPRID,
      "gender": gender,
    }..removeWhere((k, v) => v == null);
  }
}
