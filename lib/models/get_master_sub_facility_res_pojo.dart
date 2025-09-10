import 'package:json_annotation/json_annotation.dart';

part 'get_master_sub_facility_res_pojo.g.dart';

@JsonSerializable()
class GetMasterSubFacilityResPojo {
  final bool status;
  @JsonKey(name: 'status_code')
  final String statusCode;
  final String message;
  final List<SubFacility> data;

  GetMasterSubFacilityResPojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetMasterSubFacilityResPojo.fromJson(Map<String, dynamic> json) =>
      _$GetMasterSubFacilityResPojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetMasterSubFacilityResPojoToJson(this);
}

@JsonSerializable()
class SubFacility {
  @JsonKey(name: 'district_id', fromJson: _parseInt, toJson: _parseInt)
  final int districtId;
  @JsonKey(name: 'taluka_id', fromJson: _parseString, toJson: _parseString)
  final String talukaId;
  @JsonKey(name: 'health_facility_id', fromJson: _parseInt, toJson: _parseInt)
  final int healthFacilityId;
  @JsonKey(
    name: 'health_sub_facility_id',
    fromJson: _parseInt,
    toJson: _parseInt,
  )
  final int healthSubFacilityId;
  @JsonKey(
    name: 'health_sub_centre_name',
    fromJson: _parseString,
    toJson: _parseString,
  )
  final String healthSubCentreName;
  @JsonKey(name: 'sub_hfrid', fromJson: _parseString, toJson: _parseString)
  final String subHfrid;

  SubFacility({
    required this.districtId,
    required this.talukaId,
    required this.healthFacilityId,
    required this.healthSubFacilityId,
    required this.healthSubCentreName,
    required this.subHfrid,
  });

  factory SubFacility.fromJson(Map<String, dynamic> json) =>
      _$SubFacilityFromJson(json);

  Map<String, dynamic> toJson() => _$SubFacilityToJson(this);
}

int _parseInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

String _parseString(dynamic value) {
  if (value == null) return '';
  return value.toString();
}
