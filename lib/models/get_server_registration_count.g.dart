// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_server_registration_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetServerRegistrationCount _$GetServerRegistrationCountFromJson(
        Map<String, dynamic> json) =>
    GetServerRegistrationCount(
      anmId: json['ANM_ID'] as String,
      stateCode: json['state_code'] as String,
      districtCode: json['District_Code'] as String,
      ruralUrban: json['Rural_Urban'] as String,
      healthBlockCode: json['HealthBlock_Code'] as String,
      talukaCode: json['Taluka_Code'] as String,
      healthFacilityCode: json['HealthFacility_Code'] as String,
      healthSubFacilityCode: json['HealthSubFacility_Code'] as String,
      villageCode: json['Village_Code'] as String,
      mode: json['Mode'] as String,
    );

Map<String, dynamic> _$GetServerRegistrationCountToJson(
        GetServerRegistrationCount instance) =>
    <String, dynamic>{
      'ANM_ID': instance.anmId,
      'state_code': instance.stateCode,
      'District_Code': instance.districtCode,
      'Rural_Urban': instance.ruralUrban,
      'HealthBlock_Code': instance.healthBlockCode,
      'Taluka_Code': instance.talukaCode,
      'HealthFacility_Code': instance.healthFacilityCode,
      'HealthSubFacility_Code': instance.healthSubFacilityCode,
      'Village_Code': instance.villageCode,
      'Mode': instance.mode,
    };
