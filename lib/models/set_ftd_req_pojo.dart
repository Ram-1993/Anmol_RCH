import 'package:json_annotation/json_annotation.dart';

part 'set_ftd_req_pojo.g.dart';

@JsonSerializable()
class SetFtdReqPojo {
  @JsonKey(name: "health_provider_id")
  String? healthProviderId;

  @JsonKey(name: "health_provider_type")
  String? healthProviderType;

  @JsonKey(name: "mobile_no")
  String? mobileNo;

  @JsonKey(name: "state_code")
  String? stateCode;

  @JsonKey(name: "district_code")
  String? districtCode;

  @JsonKey(name: "taluka_code")
  String? talukaCode;

  @JsonKey(name: "health_block_code")
  String? healthBlockCode;

  @JsonKey(name: "health_facility_code")
  String? healthFacilityCode;

  @JsonKey(name: "health_subfacility_code")
  String? healthSubfacilityCode;

  @JsonKey(name: "village_code")
  String? villageCode;

  @JsonKey(name: "imei_code")
  String? imeiCode;

  @JsonKey(name: "mac_address")
  String? macAddress;

  @JsonKey(name: "ip_address")
  String? ipAddress;

  @JsonKey(name: "apk_version")
  String? apkVersion;

  @JsonKey(name: "start_time")
  String? startTime;

  @JsonKey(name: "end_time")
  String? endTime;

  @JsonKey(name: "hit_count")
  String? hitCount;

  @JsonKey(name: "api_status_code")
  String? apiStatusCode;

  @JsonKey(name: "api_status_message")
  String? apiStatusMessage;

  @JsonKey(name: "api_end_point")
  String? apiEndPoint;

  SetFtdReqPojo({
    this.healthProviderId,
    this.healthProviderType,
    this.mobileNo,
    this.stateCode,
    this.districtCode,
    this.talukaCode,
    this.healthBlockCode,
    this.healthFacilityCode,
    this.healthSubfacilityCode,
    this.villageCode,
    this.imeiCode,
    this.macAddress,
    this.ipAddress,
    this.apkVersion,
    this.startTime,
    this.endTime,
    this.hitCount,
    this.apiStatusCode,
    this.apiStatusMessage,
    this.apiEndPoint,
  });

  /// From JSON
  factory SetFtdReqPojo.fromJson(Map<String, dynamic> json) =>
      _$SetFtdReqPojoFromJson(json);

  /// To JSON
  Map<String, dynamic> toJson() => _$SetFtdReqPojoToJson(this);
}
