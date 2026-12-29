// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_village_detail_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetVillageDetailResponsePojo _$GetVillageDetailResponsePojoFromJson(
        Map<String, dynamic> json) =>
    GetVillageDetailResponsePojo(
      status: json['status'] as bool,
      statusCode: json['status_code'] as String,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetVillageDetailResponsePojoToJson(
        GetVillageDetailResponsePojo instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      villageDetail: (json['Village_Detail'] as List<dynamic>)
          .map((e) => VillageDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      ashaDetail: (json['Asha_Detail'] as List<dynamic>)
          .map((e) => AshaDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'Village_Detail': instance.villageDetail.map((e) => e.toJson()).toList(),
      'Asha_Detail': instance.ashaDetail.map((e) => e.toJson()).toList(),
    };

AshaDetail _$AshaDetailFromJson(Map<String, dynamic> json) => AshaDetail(
      healthSubFacilityCode: json['HealthSubFacility_Code'] as String,
      villageCode: json['Village_Code'] as String,
      ashaName: json['Asha_name'] as String,
      ashaMob: json['Asha_Mob'] as String,
      ashaCode: json['Asha_Code'] as String,
    );

Map<String, dynamic> _$AshaDetailToJson(AshaDetail instance) =>
    <String, dynamic>{
      'HealthSubFacility_Code': instance.healthSubFacilityCode,
      'Village_Code': instance.villageCode,
      'Asha_name': instance.ashaName,
      'Asha_Mob': instance.ashaMob,
      'Asha_Code': instance.ashaCode,
    };

VillageDetail _$VillageDetailFromJson(Map<String, dynamic> json) =>
    VillageDetail(
      stateCode: (json['State_Code'] as num).toInt(),
      districtCode: json['District_Code'] as String,
      districtName: json['District_Name'] as String,
      tCode: json['TCode'] as String,
      talukaName: json['Taluka_Name'] as String,
      blockCode: json['Block_Code'] as String,
      blockName: json['Block_Name'] as String,
      healthFacilityCode: json['HealthFacilty_Code'] as String,
      facilityName: json['Facility_Name'] as String,
      subCentreId: json['SubCentre_ID'] as String,
      subCentreName: json['SubCentre_Name'] as String,
      villageCode: json['Village_Code'] as String,
      villageName: json['Village_Name'] as String,
      healthFacilityType: (json['HealthFacilty_Type'] as num).toInt(),
    );

Map<String, dynamic> _$VillageDetailToJson(VillageDetail instance) =>
    <String, dynamic>{
      'State_Code': instance.stateCode,
      'District_Code': instance.districtCode,
      'District_Name': instance.districtName,
      'TCode': instance.tCode,
      'Taluka_Name': instance.talukaName,
      'Block_Code': instance.blockCode,
      'Block_Name': instance.blockName,
      'HealthFacilty_Code': instance.healthFacilityCode,
      'Facility_Name': instance.facilityName,
      'SubCentre_ID': instance.subCentreId,
      'SubCentre_Name': instance.subCentreName,
      'Village_Code': instance.villageCode,
      'Village_Name': instance.villageName,
      'HealthFacilty_Type': instance.healthFacilityType,
    };
