// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_village_wise_record_res_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetVillageWiseRecordResPojo _$GetVillageWiseRecordResPojoFromJson(
        Map<String, dynamic> json) =>
    GetVillageWiseRecordResPojo(
      status: json['status'] as bool?,
      statusCode: json['status_code'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VillageData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetVillageWiseRecordResPojoToJson(
        GetVillageWiseRecordResPojo instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
