// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_master_block_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMasterBlockPojo _$GetMasterBlockPojoFromJson(Map<String, dynamic> json) =>
    GetMasterBlockPojo(
      stateCode: _asString(json['state_code']),
      districtCode: json['district_code'] as String,
      healthBlockCode: json['health_block_code'] as String,
      talukaCode: json['taluka_code'] as String,
    );

Map<String, dynamic> _$GetMasterBlockPojoToJson(GetMasterBlockPojo instance) =>
    <String, dynamic>{
      'state_code': instance.stateCode,
      'district_code': instance.districtCode,
      'health_block_code': instance.healthBlockCode,
      'taluka_code': instance.talukaCode,
    };
