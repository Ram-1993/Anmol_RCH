import 'package:json_annotation/json_annotation.dart';

part 'get_immu_master_pojo.g.dart';

@JsonSerializable()
class GetImmuMasterPojo {
  @JsonKey(name: 'state_code')
  final String stateCode;

  GetImmuMasterPojo({
    required this.stateCode,
  });

  /// From JSON
  factory GetImmuMasterPojo.fromJson(Map<String, dynamic> json) =>
      _$GetImmuMasterPojoFromJson(json);

  /// To JSON
  Map<String, dynamic> toJson() => _$GetImmuMasterPojoToJson(this);
}
