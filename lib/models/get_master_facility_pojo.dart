import 'package:json_annotation/json_annotation.dart';

part 'get_master_facility_pojo.g.dart';

@JsonSerializable()
class GetMasterFacilityPojo {
  @JsonKey(name: 'state_code')
  final String stateCode;

  @JsonKey(name: 'district_code')
  final String districtCode;

  @JsonKey(name: 'health_block_code')
  final String healthBlockCode;

  @JsonKey(name: 'taluka_code')
  final String talukaCode;

  @JsonKey(name: 'health_facility_type')
  final String healthFacilityType;

  GetMasterFacilityPojo({
    required this.stateCode,
    required this.districtCode,
    required this.healthBlockCode,
    required this.talukaCode,
    required this.healthFacilityType,
  });

  factory GetMasterFacilityPojo.fromJson(Map<String, dynamic> json) =>
      _$GetMasterFacilityPojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetMasterFacilityPojoToJson(this);
}
