import 'package:json_annotation/json_annotation.dart';

part 'get_master_block_pojo.g.dart';

@JsonSerializable()
class GetMasterBlockPojo {
  @JsonKey(name: 'state_code', fromJson: _asString)
  final String stateCode;

  @JsonKey(name: 'district_code')
  final String districtCode;

  @JsonKey(name: 'health_block_code')
  final String healthBlockCode;

  @JsonKey(name: 'taluka_code')
  final String talukaCode;

  GetMasterBlockPojo({
    required this.stateCode,
    required this.districtCode,
    required this.healthBlockCode,
    required this.talukaCode,
  });

  /// Factory: From JSON → Object
  factory GetMasterBlockPojo.fromJson(Map<String, dynamic> json) =>
      _$GetMasterBlockPojoFromJson(json);

  /// To JSON → Map
  Map<String, dynamic> toJson() => _$GetMasterBlockPojoToJson(this);
}

String _asString(dynamic v) => v?.toString() ?? '';
