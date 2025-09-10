// get_master_village_res_pojo.dart
import '../utils/safe_convert.dart';


class GetMasterVillageResPojo {
  final bool status;
  final String statusCode;
  final String message;
  final List<Village> data;

  GetMasterVillageResPojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetMasterVillageResPojo.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return GetMasterVillageResPojo(
      status: asBool(json['status']),
      statusCode: asString(json['status_code']),
      message: asString(json['message']),
      data: dataList.map((e) => Village.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'status_code': statusCode,
    'message': message,
    'data': data.map((e) => e.toJson()).toList(),
  };
}

class Village {
  final String stateCode;
  final String districtId;
  final String talukaId;
  final String healthFacilityId;
  final String healthSubFacilityId;
  final String villageId;
  final String villageName;
  final String facilityType;

  Village({
    required this.stateCode,
    required this.districtId,
    required this.talukaId,
    required this.healthFacilityId,
    required this.healthSubFacilityId,
    required this.villageId,
    required this.villageName,
    required this.facilityType,
  });

  factory Village.fromJson(Map<String, dynamic> json) {
    return Village(
      stateCode: asString(json['state_code']),
      districtId: asString(json['district_id']),
      talukaId: asString(json['taluka_id']),
      healthFacilityId: asString(json['health_facility_id']),
      healthSubFacilityId: asString(json['health_sub_facility_id']),
      villageId: asString(json['village_id']),
      villageName: asString(json['village_name']),
      facilityType: asString(json['facility_type']),
    );
  }

  Map<String, dynamic> toJson() => {
    'state_code': stateCode,
    'district_id': districtId,
    'taluka_id': talukaId,
    'health_facility_id': healthFacilityId,
    'health_sub_facility_id': healthSubFacilityId,
    'village_id': villageId,
    'village_name': villageName,
    'facility_type': facilityType,
  };
}
