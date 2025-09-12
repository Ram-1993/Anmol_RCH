import 'package:json_annotation/json_annotation.dart';

part 'get_server_registration_response.g.dart';

@JsonSerializable()
class GetServerRegistrationResponse {
  final bool status;
  @JsonKey(name: 'status_code')
  final String statusCode;
  final String message;
  final Data? data;

  GetServerRegistrationResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory GetServerRegistrationResponse.fromJson(Map<String, dynamic> json) =>
      _$GetServerRegistrationResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetServerRegistrationResponseToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: 'Records')
  final List<Record> records;

  Data({required this.records});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Record {
  @JsonKey(name: 'Total_Count')
  final int count;

  Record({required this.count});

  factory Record.fromJson(Map<String, dynamic> json) => _$RecordFromJson(json);

  Map<String, dynamic> toJson() => _$RecordToJson(this);
}
