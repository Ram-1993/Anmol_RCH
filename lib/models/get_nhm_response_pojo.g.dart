// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_nhm_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetNhmResponsePojo _$GetNhmResponsePojoFromJson(Map<String, dynamic> json) =>
    GetNhmResponsePojo(
      status: json['status'] as bool,
      statusCode: json['status_code'] as String,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => NhmDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetNhmResponsePojoToJson(GetNhmResponsePojo instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };

NhmDetail _$NhmDetailFromJson(Map<String, dynamic> json) => NhmDetail(
  stateCode: (json['State_Code'] as num?)?.toInt(),
  stateName: json['StateName'] as String?,
  districtCode: (json['District_Code'] as num?)?.toInt(),
  districtName: json['DIST_NAME_ENG'] as String?,
  districtMddsCode: (json['District_MDDSCode'] as num?)?.toInt(),
  ruralUrban: json['Rural_Urban'] as String?,
  healthBlockCode: (json['HealthBlock_Code'] as num?)?.toInt(),
  blockName: json['Block_Name_E'] as String?,
  healthFacilityType: (json['HealthFacility_Type'] as num?)?.toInt(),
  healthFacilityCode: (json['HealthFacilty_Code'] as num?)?.toInt(),
  phcName: json['PHC_NAME'] as String?,
  talukaCode: json['Taluka_Code'] as String?,
  talukaName: json['Taluka_Name'] as String?,
  healthSubFacilityCode: (json['HealthSubFacility_Code'] as num?)?.toInt(),
  subPhcName: json['SUBPHC_NAME_E'] as String?,
  villageCode: (json['Village_Code'] as num?)?.toInt(),
  villageName: json['Village_Name'] as String?,
  name: json['name'] as String?,
  contactNo: json['Contact_No'] as String?,
  aadhaarNo: json['Aadhaar_No'] as String?,
  ashaName: json['ashaName'] as String?,
  ashaId: json['ashaId'] as String?,
  anmId: json['anmId'] as String?,
  healthSubFacilityMapped: (json['HealthSubFacilityMapped'] as num?)?.toInt(),
  totalVillageMapped: json['TotalVillageMapped'] as String?,
  typeId: (json['type_id'] as num?)?.toInt(),
  Message: json['Message'] as String?,
  hprId: json['HPRID'] as String?,
  gender: json['Gender'] as String?,
);

Map<String, dynamic> _$NhmDetailToJson(NhmDetail instance) => <String, dynamic>{
  'State_Code': instance.stateCode,
  'StateName': instance.stateName,
  'District_Code': instance.districtCode,
  'DIST_NAME_ENG': instance.districtName,
  'District_MDDSCode': instance.districtMddsCode,
  'Rural_Urban': instance.ruralUrban,
  'HealthBlock_Code': instance.healthBlockCode,
  'Block_Name_E': instance.blockName,
  'HealthFacility_Type': instance.healthFacilityType,
  'HealthFacilty_Code': instance.healthFacilityCode,
  'PHC_NAME': instance.phcName,
  'Taluka_Code': instance.talukaCode,
  'Taluka_Name': instance.talukaName,
  'HealthSubFacility_Code': instance.healthSubFacilityCode,
  'SUBPHC_NAME_E': instance.subPhcName,
  'Village_Code': instance.villageCode,
  'Village_Name': instance.villageName,
  'name': instance.name,
  'Contact_No': instance.contactNo,
  'Aadhaar_No': instance.aadhaarNo,
  'ashaName': instance.ashaName,
  'ashaId': instance.ashaId,
  'anmId': instance.anmId,
  'HealthSubFacilityMapped': instance.healthSubFacilityMapped,
  'TotalVillageMapped': instance.totalVillageMapped,
  'type_id': instance.typeId,
  'Message': instance.Message,
  'HPRID': instance.hprId,
  'Gender': instance.gender,
};
