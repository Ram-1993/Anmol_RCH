// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_village_details_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetVillageDetailsPojoRequest _$GetVillageDetailsPojoRequestFromJson(
        Map<String, dynamic> json) =>
    GetVillageDetailsPojoRequest(
      anmId: json['anm_id'] as String,
      stateId: json['state_id'] as String,
      timeStamp: json['time_stamp'] as String,
    );

Map<String, dynamic> _$GetVillageDetailsPojoRequestToJson(
        GetVillageDetailsPojoRequest instance) =>
    <String, dynamic>{
      'anm_id': instance.anmId,
      'state_id': instance.stateId,
      'time_stamp': instance.timeStamp,
    };
