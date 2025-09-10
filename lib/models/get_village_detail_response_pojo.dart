import 'package:json_annotation/json_annotation.dart';

part 'get_village_detail_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class GetVillageDetailResponsePojo {
  final bool status;

  @JsonKey(name: 'status_code')
  final String statusCode;

  final String message;

  final Data? data;

  GetVillageDetailResponsePojo({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory GetVillageDetailResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$GetVillageDetailResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetVillageDetailResponsePojoToJson(this);

  @override
  String toString() {
    return 'GetVillageDetailResponsePojo{status: $status, statusCode: $statusCode, message: $message, data: $data}';
  }
}


@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: 'Village_Detail')
  final List<VillageDetail> villageDetail;

  @JsonKey(name: 'Asha_Detail')
  final List<AshaDetail> ashaDetail;

  Data({required this.villageDetail, required this.ashaDetail});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);

  @override
  String toString() {
    return 'Data{villageDetail: $villageDetail, ashaDetail: $ashaDetail}';
  }
}

@JsonSerializable()
class AshaDetail {
  @JsonKey(name: 'HealthSubFacility_Code')
  final String healthSubFacilityCode;

  @JsonKey(name: 'Village_Code')
  final String villageCode;

  @JsonKey(name: 'Asha_name')
  final String ashaName;

  @JsonKey(name: 'Asha_Mob')
  final String ashaMob;

  @JsonKey(name: 'Asha_Code')
  final String ashaCode;

  AshaDetail({
    required this.healthSubFacilityCode,
    required this.villageCode,
    required this.ashaName,
    required this.ashaMob,
    required this.ashaCode,
  });

  factory AshaDetail.fromJson(Map<String, dynamic> json) =>
      _$AshaDetailFromJson(json);

  Map<String, dynamic> toJson() => _$AshaDetailToJson(this);

  @override
  String toString() {
    return 'AshaDetail{healthSubFacilityCode: $healthSubFacilityCode, villageCode: $villageCode, ashaName: $ashaName, ashaMob: $ashaMob, ashaCode: $ashaCode}';
  }
}

@JsonSerializable()
class VillageDetail {
  @JsonKey(name: 'State_Code')
  final int stateCode;

  @JsonKey(name: 'District_Code')
  final String districtCode;

  @JsonKey(name: 'District_Name')
  final String districtName;

  @JsonKey(name: 'TCode')
  final String tCode;

  @JsonKey(name: 'Taluka_Name')
  final String talukaName;

  @JsonKey(name: 'Block_Code')
  final String blockCode;

  @JsonKey(name: 'Block_Name')
  final String blockName;

  @JsonKey(name: 'HealthFacilty_Code')
  final String healthFacilityCode;

  @JsonKey(name: 'Facility_Name')
  final String facilityName;

  @JsonKey(name: 'SubCentre_ID')
  final String subCentreId;

  @JsonKey(name: 'SubCentre_Name')
  final String subCentreName;

  @JsonKey(name: 'Village_Code')
  final String villageCode;

  @JsonKey(name: 'Village_Name')
  final String villageName;

  @JsonKey(name: 'HealthFacilty_Type')
  final int healthFacilityType;

  VillageDetail({
    required this.stateCode,
    required this.districtCode,
    required this.districtName,
    required this.tCode,
    required this.talukaName,
    required this.blockCode,
    required this.blockName,
    required this.healthFacilityCode,
    required this.facilityName,
    required this.subCentreId,
    required this.subCentreName,
    required this.villageCode,
    required this.villageName,
    required this.healthFacilityType,
  });

  factory VillageDetail.fromJson(Map<String, dynamic> json) =>
      _$VillageDetailFromJson(json);

  Map<String, dynamic> toJson() => _$VillageDetailToJson(this);

  @override
  String toString() {
    return 'VillageDetail{stateCode: $stateCode, districtCode: $districtCode, districtName: $districtName, tCode: $tCode, talukaName: $talukaName, blockCode: $blockCode, blockName: $blockName, healthFacilityCode: $healthFacilityCode, facilityName: $facilityName, subCentreId: $subCentreId, subCentreName: $subCentreName, villageCode: $villageCode, villageName: $villageName, healthFacilityType: $healthFacilityType}';
  }
}
