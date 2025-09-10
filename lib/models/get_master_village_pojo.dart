import '../utils/safe_convert.dart';


class GetMasterVillagePojo {
  final String stateCode;
  final String districtCode;
  final String healthFacilityCode;
  final String talukaCode;
  final String healthSubCentreCode;
  final String villageCode;
  final String timestamp;

  GetMasterVillagePojo({
    required this.stateCode,
    required this.districtCode,
    required this.healthFacilityCode,
    required this.talukaCode,
    required this.healthSubCentreCode,
    required this.villageCode,
    required this.timestamp,
  });

  factory GetMasterVillagePojo.fromJson(Map<String, dynamic> json) {
    return GetMasterVillagePojo(
      stateCode: asString(json['state_code']),
      districtCode: asString(json['district_code']),
      healthFacilityCode: asString(json['health_facility_code']),
      talukaCode: asString(json['taluka_code']),
      healthSubCentreCode: asString(json['health_subfacility_code']),
      villageCode: asString(json['village_code']),
      timestamp: asString(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'state_code': stateCode,
      'district_code': districtCode,
      'health_facility_code': healthFacilityCode,
      'taluka_code': talukaCode,
      'health_subfacility_code': healthSubCentreCode,
      'village_code': villageCode,
      'timestamp': timestamp,
    };
  }
}
