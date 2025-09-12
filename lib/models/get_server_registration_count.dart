import 'package:json_annotation/json_annotation.dart';

part 'get_server_registration_count.g.dart';

@JsonSerializable()
class GetServerRegistrationCount {
  @JsonKey(name: 'ANM_ID')
  final String anmId;

  @JsonKey(name: 'state_code')
  final String stateCode;

  @JsonKey(name: 'District_Code')
  final String districtCode;

  @JsonKey(name: 'Rural_Urban')
  final String ruralUrban;

  @JsonKey(name: 'HealthBlock_Code')
  final String healthBlockCode;

  @JsonKey(name: 'Taluka_Code')
  final String talukaCode;

  @JsonKey(name: 'HealthFacility_Code')
  final String healthFacilityCode;

  @JsonKey(name: 'HealthSubFacility_Code')
  final String healthSubFacilityCode;

  @JsonKey(name: 'Village_Code')
  final String villageCode;

  @JsonKey(name: 'Mode')
  final String mode;

  GetServerRegistrationCount({
    required this.anmId,
    required this.stateCode,
    required this.districtCode,
    required this.ruralUrban,
    required this.healthBlockCode,
    required this.talukaCode,
    required this.healthFacilityCode,
    required this.healthSubFacilityCode,
    required this.villageCode,
    required this.mode,
  });

  factory GetServerRegistrationCount.fromJson(Map<String, dynamic> json) =>
      _$GetServerRegistrationCountFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetServerRegistrationCountToJson(this);
}
