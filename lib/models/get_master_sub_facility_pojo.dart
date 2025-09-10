class GetMasterSubFacilityPojo {
  final String stateCode;
  final String districtCode;
  final String healthFacilityCode;
  final String talukaCode;
  final String healthSubCentreCode;

  GetMasterSubFacilityPojo({
    required this.stateCode,
    required this.districtCode,
    required this.healthFacilityCode,
    required this.talukaCode,
    required this.healthSubCentreCode,
  });

  factory GetMasterSubFacilityPojo.fromJson(Map<String, dynamic> json) {
    return GetMasterSubFacilityPojo(
      stateCode: json['state_code'] as String,
      districtCode: json['district_code'] as String,
      healthFacilityCode: json['health_facility_code'] as String,
      talukaCode: json['taluka_code'] as String,
      healthSubCentreCode: json['health_subcentre_code'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'state_code': stateCode,
      'district_code': districtCode,
      'health_facility_code': healthFacilityCode,
      'taluka_code': talukaCode,
      'health_subcentre_code': healthSubCentreCode,
    };
  }
}
