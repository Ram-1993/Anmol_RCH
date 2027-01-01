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

Map<String, dynamic> _$NhmDetailToJson(NhmDetail instance) => <String, dynamic>{
      'State_Code': instance.stateCode,
      'StateName': instance.StateName,
      'District_Code': instance.districtCode,
      'DIST_NAME_ENG': instance.districtNameEng,
      'District_MDDSCode': instance.District_MDDSCode,
      'Rural_Urban': instance.Rural_Urban,
      'HealthBlock_Code': instance.HealthBlock_Code,
      'Block_Name_E': instance.Block_Name_E,
      'HealthFacility_Type': instance.HealthFacility_Type,
      'HealthFacilty_Code': instance.HealthFacilty_Code,
      'PHC_NAME': instance.PHC_NAME,
      'Taluka_Code': instance.Taluka_Code,
      'Taluka_Name': instance.Taluka_Name,
      'HealthSubFacility_Code': instance.HealthSubFacility_Code,
      'SUBPHC_NAME_E': instance.SUBPHC_NAME_E,
      'Village_Code': instance.Village_Code,
      'Village_Name': instance.Village_Name,
      'Name': instance.Name,
      'Contact_No': instance.Contact_No,
      'Aadhaar_No': instance.Aadhaar_No,
      'HealthSubFacilityMapped': instance.HealthSubFacilityMapped,
      'TotalVillageMapped': instance.TotalVillageMapped,
      'type_id': instance.type_id,
      'message': instance.message,
      'HPRID': instance.HPRID,
      'Gender': instance.Gender,
    };
