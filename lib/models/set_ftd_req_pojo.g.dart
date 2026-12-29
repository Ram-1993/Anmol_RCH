// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_ftd_req_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetFtdReqPojo _$SetFtdReqPojoFromJson(Map<String, dynamic> json) =>
    SetFtdReqPojo(
      healthProviderId: json['health_provider_id'] as String?,
      healthProviderType: json['health_provider_type'] as String?,
      mobileNo: json['mobile_no'] as String?,
      stateCode: json['state_code'] as String?,
      districtCode: json['district_code'] as String?,
      talukaCode: json['taluka_code'] as String?,
      healthBlockCode: json['health_block_code'] as String?,
      healthFacilityCode: json['health_facility_code'] as String?,
      healthSubfacilityCode: json['health_subfacility_code'] as String?,
      villageCode: json['village_code'] as String?,
      imeiCode: json['imei_code'] as String?,
      macAddress: json['mac_address'] as String?,
      ipAddress: json['ip_address'] as String?,
      apkVersion: json['apk_version'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      hitCount: json['hit_count'] as String?,
      apiStatusCode: json['api_status_code'] as String?,
      apiStatusMessage: json['api_status_message'] as String?,
      apiEndPoint: json['api_end_point'] as String?,
    );

Map<String, dynamic> _$SetFtdReqPojoToJson(SetFtdReqPojo instance) =>
    <String, dynamic>{
      'health_provider_id': instance.healthProviderId,
      'health_provider_type': instance.healthProviderType,
      'mobile_no': instance.mobileNo,
      'state_code': instance.stateCode,
      'district_code': instance.districtCode,
      'taluka_code': instance.talukaCode,
      'health_block_code': instance.healthBlockCode,
      'health_facility_code': instance.healthFacilityCode,
      'health_subfacility_code': instance.healthSubfacilityCode,
      'village_code': instance.villageCode,
      'imei_code': instance.imeiCode,
      'mac_address': instance.macAddress,
      'ip_address': instance.ipAddress,
      'apk_version': instance.apkVersion,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'hit_count': instance.hitCount,
      'api_status_code': instance.apiStatusCode,
      'api_status_message': instance.apiStatusMessage,
      'api_end_point': instance.apiEndPoint,
    };
