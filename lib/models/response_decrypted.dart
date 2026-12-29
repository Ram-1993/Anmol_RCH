import 'package:json_annotation/json_annotation.dart';

part 'response_decrypted.g.dart';

@JsonSerializable()
class ResponseDecrypted {
  @JsonKey(name: 'response')
  String? response;

  ResponseDecrypted({this.response});

  factory ResponseDecrypted.fromJson(Map<String, dynamic> json) =>
      _$ResponseDecryptedFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDecryptedToJson(this);
}
