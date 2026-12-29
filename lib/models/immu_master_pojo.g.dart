// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'immu_master_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImmuMasterPojo _$ImmuMasterPojoFromJson(Map<String, dynamic> json) =>
    ImmuMasterPojo(
      status: json['status'] as bool,
      statusCode: json['status_code'] as String,
      message: json['message'] as String,
      immunizations: (json['data'] as List<dynamic>)
          .map((e) => Immunization.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ImmuMasterPojoToJson(ImmuMasterPojo instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.immunizations.map((e) => e.toJson()).toList(),
    };

Immunization _$ImmunizationFromJson(Map<String, dynamic> json) => Immunization(
      immuCode: (json['immu_code'] as num).toInt(),
      immuName: json['immu_name'] as String,
      immuOrder: (json['immu_order'] as num).toInt(),
      flag: (json['flag'] as num).toInt(),
    );

Map<String, dynamic> _$ImmunizationToJson(Immunization instance) =>
    <String, dynamic>{
      'immu_code': instance.immuCode,
      'immu_name': instance.immuName,
      'immu_order': instance.immuOrder,
      'flag': instance.flag,
    };
