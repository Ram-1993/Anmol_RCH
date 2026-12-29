// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_master_block_res_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMasterBlockResPojo _$GetMasterBlockResPojoFromJson(
        Map<String, dynamic> json) =>
    GetMasterBlockResPojo(
      status: json['status'] as bool,
      statusCode: json['status_code'] as String,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => Block.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetMasterBlockResPojoToJson(
        GetMasterBlockResPojo instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };

Block _$BlockFromJson(Map<String, dynamic> json) => Block(
      healthBlockId: (json['health_block_id'] as num).toInt(),
      healthBlockName: json['health_block_name'] as String,
      districtId: (json['district_id'] as num).toInt(),
      talukaId: json['taluka_id'] as String,
      mddsCode: (json['mdds_code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BlockToJson(Block instance) => <String, dynamic>{
      'health_block_id': instance.healthBlockId,
      'health_block_name': instance.healthBlockName,
      'district_id': instance.districtId,
      'taluka_id': instance.talukaId,
      'mdds_code': instance.mddsCode,
    };
