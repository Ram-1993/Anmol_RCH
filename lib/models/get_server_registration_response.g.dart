// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_server_registration_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetServerRegistrationResponse _$GetServerRegistrationResponseFromJson(
        Map<String, dynamic> json) =>
    GetServerRegistrationResponse(
      status: json['status'] as bool,
      statusCode: json['status_code'] as String,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetServerRegistrationResponseToJson(
        GetServerRegistrationResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      records: (json['Records'] as List<dynamic>)
          .map((e) => Record.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'Records': instance.records,
    };

Record _$RecordFromJson(Map<String, dynamic> json) => Record(
      count: (json['Total_Count'] as num).toInt(),
    );

Map<String, dynamic> _$RecordToJson(Record instance) => <String, dynamic>{
      'Total_Count': instance.count,
    };
