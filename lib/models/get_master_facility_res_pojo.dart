import 'package:anmol/utils/safe_convert.dart';

class GetMasterFacilityResPojo {
  final bool status;
  final String statusCode;
  final String message;
  final List<Facility> data;

  GetMasterFacilityResPojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetMasterFacilityResPojo.fromJson(Map<String, dynamic> json) {
    return GetMasterFacilityResPojo(
      status: json['status'] as bool? ?? false,
      statusCode: json['status_code'] as String? ?? '',
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => Facility.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'status_code': statusCode,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class Facility {
  final int healthFacilityId;
  final String healthFacilityName;
  final int districtId;
  final String talukaId;
  final int healthBlockId;
  final int healthFacilityType;
  final String hfrid;

  Facility({
    required this.healthFacilityId,
    required this.healthFacilityName,
    required this.districtId,
    required this.talukaId,
    required this.healthBlockId,
    required this.healthFacilityType,
    required this.hfrid,
  });

  factory Facility.fromJson(Map<String, dynamic> json) {
    return Facility(
      healthFacilityId: asInt(json['health_facility_id']),
      healthFacilityName: asString(json['Health_facility_name']),
      districtId: asInt(json['district_id']),
      talukaId: asString(json['taluka_id']),
      healthBlockId: asInt(json['health_block_id']),
      healthFacilityType: asInt(json['health_facility_type']),
      hfrid: asString(json['hfrid']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'health_facility_id': healthFacilityId,
      'Health_facility_name': healthFacilityName,
      'district_id': districtId,
      'taluka_id': talukaId,
      'health_block_id': healthBlockId,
      'health_facility_type': healthFacilityType,
      'hfrid': hfrid,
    };
  }
}
