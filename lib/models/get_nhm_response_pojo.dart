import 'package:json_annotation/json_annotation.dart';


part 'get_nhm_response_pojo.g.dart';

@JsonSerializable()
class GetNhmResponsePojo {
  final bool status;
  @JsonKey(name: 'status_code')
  final String statusCode;
  final String message;
  final List<NhmDetail> data;

  GetNhmResponsePojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetNhmResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$GetNhmResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetNhmResponsePojoToJson(this);
}

@JsonSerializable()
class NhmDetail {
  @JsonKey(name: 'State_Code')
  final int? stateCode;

  @JsonKey(name: 'StateName')
  final String? stateName;

  @JsonKey(name: 'District_Code')
  final int? districtCode;

  @JsonKey(name: 'DIST_NAME_ENG')
  final String? districtName;

  @JsonKey(name: 'District_MDDSCode')
  final int? districtMddsCode;

  @JsonKey(name: 'Rural_Urban')
  final String? ruralUrban;

  @JsonKey(name: 'HealthBlock_Code')
  final int? healthBlockCode;

  @JsonKey(name: 'Block_Name_E')
  final String? blockName;

  @JsonKey(name: 'HealthFacility_Type')
  final int? healthFacilityType;

  @JsonKey(name: 'HealthFacilty_Code')
  final int? healthFacilityCode;

  @JsonKey(name: 'PHC_NAME')
  final String? phcName;

  @JsonKey(name: 'Taluka_Code')
  final String? talukaCode;

  @JsonKey(name: 'Taluka_Name')
  final String? talukaName;

  @JsonKey(name: 'HealthSubFacility_Code')
  final int? healthSubFacilityCode;

  @JsonKey(name: 'SUBPHC_NAME_E')
  final String? subPhcName;

  @JsonKey(name: 'Village_Code')
  final int? villageCode;

  @JsonKey(name: 'Village_Name')
  final String? villageName;

  final String? name;

  @JsonKey(name: 'Contact_No')
  final String? contactNo;

  @JsonKey(name: 'Aadhaar_No')
  final String? aadhaarNo;

  final String? ashaName;
  final String? ashaId;
  final String? anmId;

  @JsonKey(name: 'HealthSubFacilityMapped')
  final int? healthSubFacilityMapped;

  @JsonKey(name: 'TotalVillageMapped')
  final String? totalVillageMapped;

  @JsonKey(name: 'type_id')
  final int? typeId;

  final String? Message;

  @JsonKey(name: 'HPRID')
  final String? hprId;

  @JsonKey(name: 'Gender')
  final String? gender;

  NhmDetail({
    this.stateCode,
    this.stateName,
    this.districtCode,
    this.districtName,
    this.districtMddsCode,
    this.ruralUrban,
    this.healthBlockCode,
    this.blockName,
    this.healthFacilityType,
    this.healthFacilityCode,
    this.phcName,
    this.talukaCode,
    this.talukaName,
    this.healthSubFacilityCode,
    this.subPhcName,
    this.villageCode,
    this.villageName,
    this.name,
    this.contactNo,
    this.aadhaarNo,
    this.ashaName,
    this.ashaId,
    this.anmId,
    this.healthSubFacilityMapped,
    this.totalVillageMapped,
    this.typeId,
    this.Message,
    this.hprId,
    this.gender,
  });

  factory NhmDetail.fromJson(Map<String, dynamic> json) =>
      _$NhmDetailFromJson(json);

  Map<String, dynamic> toJson() => _$NhmDetailToJson(this);
}

// class GetNhmResponsePojo {
//   final bool status;
//   final String statusCode;
//   final String message;
//   final List<NhmDetail> data;
//
//   GetNhmResponsePojo({
//     required this.status,
//     required this.statusCode,
//     required this.message,
//     required this.data,
//   });
//
//   factory GetNhmResponsePojo.fromJson(Map<String, dynamic> json) {
//     return GetNhmResponsePojo(
//       status: json['status'],
//       statusCode: json['status_code'],
//       message: json['message'],
//       data: (json['data'] as List).map((e) => NhmDetail.fromJson(e)).toList(),
//     );
//   }
// }
//
// class NhmDetail {
//   final int? stateCode;
//   final String? stateName;
//   final int? districtCode;
//   final String? districtName;
//   final int? districtMddsCode;
//   final String? ruralUrban;
//   final int? healthBlockCode;
//   final String? blockName;
//   final int? healthFacilityType;
//   final int? healthFacilityCode;
//   final String? phcName;
//   final String? talukaCode;
//   final String? talukaName;
//   final int? healthSubFacilityCode;
//   final String? subPhcName;
//   final int? villageCode;
//   final String? villageName;
//   final String? name;
//   final String? contactNo;
//   final String? aadhaarNo;
//   final String? ashaName;
//   final String? ashaId;
//   final String? anmId;
//   final int? healthSubFacilityMapped;
//   final String? totalVillageMapped;
//   final int? typeId;
//   final String? Message;
//   final String? hprId;
//   final String? gender;
//
//   NhmDetail({
//      this.stateCode,
//      this.stateName,
//      this.districtCode,
//      this.districtName,
//      this.districtMddsCode,
//      this.ruralUrban,
//      this.healthBlockCode,
//      this.blockName,
//      this.healthFacilityType,
//      this.healthFacilityCode,
//      this.phcName,
//      this.talukaCode,
//      this.talukaName,
//      this.healthSubFacilityCode,
//      this.subPhcName,
//      this.villageCode,
//      this.villageName,
//      this.name,
//      this.contactNo,
//      this.aadhaarNo,
//      this.ashaName,
//      this.ashaId,
//      this.anmId,
//      this.healthSubFacilityMapped,
//      this.totalVillageMapped,
//      this.typeId,
//      this.Message,
//      this.hprId,
//      this.gender,
//   });
//
//   factory NhmDetail.fromJson(Map<String, dynamic> json) {
//     return NhmDetail(
//       stateCode: json['State_Code'] ?? 0,
//       stateName: json['StateName'] ?? '',
//       districtCode: json['District_Code'] ?? 0,
//       districtName: json['DIST_NAME_ENG'] ?? '',
//       districtMddsCode: json['District_MDDSCode'] ?? 0,
//       ruralUrban: json['Rural_Urban'] ?? '',
//       healthBlockCode: json['HealthBlock_Code'] ?? 0,
//       blockName: json['Block_Name_E'] ?? '',
//       healthFacilityType: json['HealthFacility_Type'] ?? 0,
//       healthFacilityCode: json['HealthFacilty_Code'] ?? 0,
//       phcName: json['PHC_NAME'] ?? '',
//       talukaCode: json['Taluka_Code'].toString(),
//       talukaName: json['Taluka_Name'].toString(),
//       healthSubFacilityCode: json['HealthSubFacility_Code'] ?? 0,
//       subPhcName: json['SUBPHC_NAME_E'] ?? '',
//       villageCode: json['Village_Code'] ?? 0,
//       villageName: json['Village_Name'] ?? '',
//       name: json['Name'] ?? '',
//       contactNo: json['Contact_No'] ?? '',
//       aadhaarNo: json['Aadhaar_No'].toString(),
//       ashaName: json['ashaName'].toString(),
//       ashaId: json['ashaId'].toString(),
//       anmId: json['anmId'].toString(),
//       healthSubFacilityMapped: json['HealthSubFacilityMapped'] ?? 0,
//       totalVillageMapped: json['TotalVillageMapped'].toString(),
//       typeId: json['type_id'] ?? 0,
//       Message: json['Message'],
//       hprId: json['HPRID'],
//       gender: json['Gender'] ?? '',
//     );
//   }
//
//   @override
//   String toString() {
//     return 'NhmDetail{stateCode: $stateCode, stateName: $stateName, districtCode: $districtCode, districtName: $districtName, districtMddsCode: $districtMddsCode, ruralUrban: $ruralUrban, healthBlockCode: $healthBlockCode, blockName: $blockName, healthFacilityType: $healthFacilityType, healthFacilityCode: $healthFacilityCode, phcName: $phcName, talukaCode: $talukaCode, talukaName: $talukaName, healthSubFacilityCode: $healthSubFacilityCode, subPhcName: $subPhcName, villageCode: $villageCode, villageName: $villageName, name: $name, contactNo: $contactNo, aadhaarNo: $aadhaarNo, healthSubFacilityMapped: $healthSubFacilityMapped, totalVillageMapped: $totalVillageMapped, typeId: $typeId, Message: $Message, hprId: $hprId, gender: $gender}';
//   }
// }
