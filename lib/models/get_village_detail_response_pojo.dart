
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
}

@JsonSerializable()
class VillageDetail {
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

  VillageDetail({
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
  });

  factory VillageDetail.fromJson(Map<String, dynamic> json) =>
      _$VillageDetailFromJson(json);

  Map<String, dynamic> toJson() => _$VillageDetailToJson(this);
}


// import 'dart:convert';
//
// GetVillageDetailResponsePojo getVillageDetailResponsePojoFromJson(String str) =>
//     GetVillageDetailResponsePojo.fromJson(json.decode(str));
//
// String getVillageDetailResponsePojoToJson(GetVillageDetailResponsePojo data) =>
//     json.encode(data.toJson());
//
// class GetVillageDetailResponsePojo {
//   final bool status;
//   final String statusCode;
//   final String message;
//   final Data? data;
//
//   GetVillageDetailResponsePojo({
//     required this.status,
//     required this.statusCode,
//     required this.message,
//     this.data,
//   });
//
//   factory GetVillageDetailResponsePojo.fromJson(Map<String, dynamic> json) =>
//       GetVillageDetailResponsePojo(
//         status: json["status"] ?? false,
//         statusCode: json["status_code"] ?? "",
//         message: json["message"] ?? "",
//         data: json["data"] != null ? Data.fromJson(json["data"]) : null,
//       );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "status_code": statusCode,
//     "message": message,
//     "data": data?.toJson(),
//   };
// }
//
// class Data {
//   final List<VillageDetail> villageDetail;
//   final List<AshaDetail> ashaDetail;
//
//   Data({required this.villageDetail, required this.ashaDetail});
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//     villageDetail: json["Village_Detail"] != null
//         ? List<VillageDetail>.from(
//             json["Village_Detail"].map((x) => VillageDetail.fromJson(x)),
//           )
//         : [],
//     ashaDetail: json["Asha_Detail"] != null
//         ? List<AshaDetail>.from(
//             json["Asha_Detail"].map((x) => AshaDetail.fromJson(x)),
//           )
//         : [],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "Village_Detail": List<dynamic>.from(villageDetail.map((x) => x.toJson())),
//     "Asha_Detail": List<dynamic>.from(ashaDetail.map((x) => x.toJson())),
//   };
// }
//
// class AshaDetail {
//   final String healthSubFacilityCode;
//   final String villageCode;
//   final String ashaName;
//   final String ashaMob;
//   final String ashaCode;
//
//   AshaDetail({
//     required this.healthSubFacilityCode,
//     required this.villageCode,
//     required this.ashaName,
//     required this.ashaMob,
//     required this.ashaCode,
//   });
//
//   factory AshaDetail.fromJson(Map<String, dynamic> json) => AshaDetail(
//     healthSubFacilityCode: json["HealthSubFacility_Code"] ?? "",
//     villageCode: json["Village_Code"] ?? "",
//     ashaName: json["Asha_name"] ?? "",
//     ashaMob: json["Asha_Mob"] ?? "",
//     ashaCode: json["Asha_Code"] ?? "",
//   );
//
//   Map<String, dynamic> toJson() => {
//     "HealthSubFacility_Code": healthSubFacilityCode,
//     "Village_Code": villageCode,
//     "Asha_name": ashaName,
//     "Asha_Mob": ashaMob,
//     "Asha_Code": ashaCode,
//   };
// }
//
// class VillageDetail {
//   final String districtCode;
//   final String districtName;
//   final String tCode;
//   final String talukaName;
//   final String blockCode;
//   final String blockName;
//   final String healthFacilityCode;
//   final String facilityName;
//   final String subCentreId;
//   final String subCentreName;
//   final String villageCode;
//   final String villageName;
//
//   VillageDetail({
//     required this.districtCode,
//     required this.districtName,
//     required this.tCode,
//     required this.talukaName,
//     required this.blockCode,
//     required this.blockName,
//     required this.healthFacilityCode,
//     required this.facilityName,
//     required this.subCentreId,
//     required this.subCentreName,
//     required this.villageCode,
//     required this.villageName,
//   });
//
//   factory VillageDetail.fromJson(Map<String, dynamic> json) => VillageDetail(
//     districtCode: json["District_Code"] ?? "",
//     districtName: json["District_Name"] ?? "",
//     tCode: json["TCode"] ?? "",
//     talukaName: json["Taluka_Name"] ?? "",
//     blockCode: json["Block_Code"] ?? "",
//     blockName: json["Block_Name"] ?? "",
//     healthFacilityCode: json["HealthFacilty_Code"] ?? "",
//     facilityName: json["Facility_Name"] ?? "",
//     subCentreId: json["SubCentre_ID"] ?? "",
//     subCentreName: json["SubCentre_Name"] ?? "",
//     villageCode: json["Village_Code"] ?? "",
//     villageName: json["Village_Name"] ?? "",
//   );
//
//   Map<String, dynamic> toJson() => {
//     "District_Code": districtCode,
//     "District_Name": districtName,
//     "TCode": tCode,
//     "Taluka_Name": talukaName,
//     "Block_Code": blockCode,
//     "Block_Name": blockName,
//     "HealthFacilty_Code": healthFacilityCode,
//     "Facility_Name": facilityName,
//     "SubCentre_ID": subCentreId,
//     "SubCentre_Name": subCentreName,
//     "Village_Code": villageCode,
//     "Village_Name": villageName,
//   };
// }
