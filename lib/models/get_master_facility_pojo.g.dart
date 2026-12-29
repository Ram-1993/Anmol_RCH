// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_master_facility_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMasterFacilityPojo _$GetMasterFacilityPojoFromJson(
        Map<String, dynamic> json) =>
    GetMasterFacilityPojo(
      stateCode: json['state_code'] as String,
      districtCode: json['district_code'] as String,
      healthBlockCode: json['health_block_code'] as String,
      talukaCode: json['taluka_code'] as String,
      healthFacilityType: json['health_facility_type'] as String,
    );

Map<String, dynamic> _$GetMasterFacilityPojoToJson(
        GetMasterFacilityPojo instance) =>
    <String, dynamic>{
      'state_code': instance.stateCode,
      'district_code': instance.districtCode,
      'health_block_code': instance.healthBlockCode,
      'taluka_code': instance.talukaCode,
      'health_facility_type': instance.healthFacilityType,
    };
