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
      'data': instance.data.map((e) => e.toJson()).toList(),
    };

NhmDetail _$NhmDetailFromJson(Map<String, dynamic> json) => NhmDetail(
      stateCode: (json['State_Code'] as num).toInt(),
      StateName: json['StateName'] as String,
      districtCode: (json['District_Code'] as num).toInt(),
      districtNameEng: json['DIST_NAME_ENG'] as String,
      District_MDDSCode: (json['District_MDDSCode'] as num).toInt(),
      Rural_Urban: json['Rural_Urban'] as String,
      HealthBlock_Code: (json['HealthBlock_Code'] as num).toInt(),
      Block_Name_E: json['Block_Name_E'] as String,
      HealthFacility_Type: (json['HealthFacility_Type'] as num).toInt(),
      HealthFacilty_Code: (json['HealthFacilty_Code'] as num).toInt(),
      PHC_NAME: json['PHC_NAME'] as String,
      Taluka_Code: json['Taluka_Code'] as String,
      Taluka_Name: json['Taluka_Name'] as String,
      HealthSubFacility_Code: (json['HealthSubFacility_Code'] as num).toInt(),
      SUBPHC_NAME_E: json['SUBPHC_NAME_E'] as String,
      Village_Code: (json['Village_Code'] as num).toInt(),
      Village_Name: json['Village_Name'] as String,
      Name: json['Name'] as String,
      Contact_No: json['Contact_No'] as String,
      Aadhaar_No: (json['Aadhaar_No'] as num).toInt(),
      HealthSubFacilityMapped: (json['HealthSubFacilityMapped'] as num).toInt(),
      TotalVillageMapped: json['TotalVillageMapped'] as String,
      type_id: (json['type_id'] as num).toInt(),
      HPRID: json['HPRID'] as String?,
      Gender: json['Gender'] as String,
    );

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
      'HPRID': instance.HPRID,
      'Gender': instance.Gender,
    };
