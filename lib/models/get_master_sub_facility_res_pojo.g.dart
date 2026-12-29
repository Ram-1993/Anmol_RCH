// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_master_sub_facility_res_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMasterSubFacilityResPojo _$GetMasterSubFacilityResPojoFromJson(
        Map<String, dynamic> json) =>
    GetMasterSubFacilityResPojo(
      status: json['status'] as bool,
      statusCode: json['status_code'] as String,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => SubFacility.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetMasterSubFacilityResPojoToJson(
        GetMasterSubFacilityResPojo instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };

SubFacility _$SubFacilityFromJson(Map<String, dynamic> json) => SubFacility(
      districtId: _parseInt(json['district_id']),
      talukaId: _parseString(json['taluka_id']),
      healthFacilityId: _parseInt(json['health_facility_id']),
      healthSubFacilityId: _parseInt(json['health_sub_facility_id']),
      healthSubCentreName: _parseString(json['health_sub_centre_name']),
      subHfrid: _parseString(json['sub_hfrid']),
    );

Map<String, dynamic> _$SubFacilityToJson(SubFacility instance) =>
    <String, dynamic>{
      'district_id': _parseInt(instance.districtId),
      'taluka_id': _parseString(instance.talukaId),
      'health_facility_id': _parseInt(instance.healthFacilityId),
      'health_sub_facility_id': _parseInt(instance.healthSubFacilityId),
      'health_sub_centre_name': _parseString(instance.healthSubCentreName),
      'sub_hfrid': _parseString(instance.subHfrid),
    };
