
import 'package:json_annotation/json_annotation.dart';
part 'request_pojo.g.dart';

@JsonSerializable()
class RequestPojo {
  final String? keel;
  final String? deel;

  RequestPojo({
    required this.keel,
    this.deel,
  });

  factory RequestPojo.fromJson(Map<String, dynamic> json) =>
      _$RequestPojoFromJson(json);

  Map<String, dynamic> toJson() => _$RequestPojoToJson(this);
}


