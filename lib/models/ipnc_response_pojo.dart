import 'package:json_annotation/json_annotation.dart';

part 'ipnc_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class IPNCResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  IPNCResponsePojo({
    this.message,
    this.result,
    this.data,
  });

  factory IPNCResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$IPNCResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$IPNCResponsePojoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: 'infant_pnc', defaultValue: [])
  final List<InfantPnc> infantPnc;

  Data({required this.infantPnc});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class InfantPnc {
  @JsonKey(name: 'RowNumber', fromJson: safeString, defaultValue: "")
  final String rowNumber;
  @JsonKey(name: 'SNo', fromJson: safeString,  defaultValue: "")
  final String sNo;
  @JsonKey(name: 'state_code', fromJson: safeString, defaultValue: "")
  final String stateCode;
  @JsonKey(name: 'District_Code',fromJson: safeString,  defaultValue: "")
  final String districtCode;
  @JsonKey(name: 'Rural_Urban',fromJson: safeString,  defaultValue: "")
  final String ruralUrban;
  @JsonKey(name: 'HealthBlock_Code', fromJson: safeString, defaultValue: "")
  final String healthBlockCode;
  @JsonKey(name: 'Taluka_Code', fromJson: safeString, defaultValue: "")
  final String talukaCode;
  @JsonKey(name: 'HealthFacility_Type', fromJson: safeString, defaultValue: "")
  final String healthFacilityType;
  @JsonKey(name: 'HealthFacility_Code', fromJson: safeString, defaultValue: "")
  final String healthFacilityCode;
  @JsonKey(name: 'HealthSubFacility_Code', fromJson: safeString, defaultValue: "")
  final String healthSubFacilityCode;
  @JsonKey(name: 'Village_Code', fromJson: safeString, defaultValue: "")
  final String villageCode;
  @JsonKey(name: 'Financial_Yr', fromJson: safeString, defaultValue: "")
  final String financialYr;
  @JsonKey(name: 'Financial_Year', fromJson: safeString, defaultValue: "")
  final String financialYear;
  @JsonKey(name: 'Registration_no', fromJson: safeString, defaultValue: "")
  final String registrationNo;
  @JsonKey(name: 'ID_No', fromJson: safeString, defaultValue: "")
  final String idNo;
  @JsonKey(name: 'InfantRegistration',fromJson: safeString,  defaultValue: "")
  final String infantRegistration;
  @JsonKey(name: 'PNC_No', fromJson: safeString, defaultValue: "")
  final String pncNo;
  @JsonKey(name: 'PNC_Type', fromJson: safeString, defaultValue: "")
  final String pncType;
  @JsonKey(name: 'PNC_Date', fromJson: safeString, defaultValue: "")
  final String pncDate;
  @JsonKey(name: 'Infant_Weight', fromJson: safeString, defaultValue: "")
  final String infantWeight;
  @JsonKey(name: 'DangerSign_Infant', fromJson: safeString, defaultValue: "")
  final String dangerSignInfant;
  @JsonKey(name: 'DangerSign_Infant_Other',fromJson: safeString,  defaultValue: "")
  final String dangerSignInfantOther;
  @JsonKey(name: 'DangerSign_Infant_length',fromJson: safeInt,  defaultValue: 0)
  final int dangerSignInfantLength;
  @JsonKey(name: 'ReferralFacility_Infant', fromJson: safeString, defaultValue: "")
  final String referralFacilityInfant;
  @JsonKey(name: 'ReferralFacilityID_Infant', fromJson: safeString, defaultValue: "")
  final String referralFacilityIDInfant;
  @JsonKey(name: 'ReferralLoationOther_Infant', fromJson: safeString, defaultValue: "")
  final String referralLocationOtherInfant;
  @JsonKey(name: 'Infant_Death', fromJson: safeString, defaultValue: "")
  final String infantDeath;
  @JsonKey(name: 'Place_of_death', fromJson: safeString, defaultValue: "")
  final String placeOfDeath;
  @JsonKey(name: 'Infant_Death_Date', fromJson: safeString, defaultValue: "")
  final String infantDeathDate;
  @JsonKey(name: 'Infant_Death_Reason', fromJson: safeString, defaultValue: "")
  final String infantDeathReason;
  @JsonKey(name: 'Infant_Death_Reason_Other', fromJson: safeString, defaultValue: "")
  final String infantDeathReasonOther;
  @JsonKey(name: 'Infant_Death_Reason_length',fromJson: safeInt, defaultValue: 0)
  final int infantDeathReasonLength;
  @JsonKey(name: 'Remarks',fromJson: safeString,  defaultValue: "")
  final String remarks;
  @JsonKey(name: 'ANM_ID', fromJson: safeString, defaultValue: "")
  final String anmId;
  @JsonKey(name: 'ASHA_ID', fromJson: safeString, defaultValue: "")
  final String ashaId;
  @JsonKey(name: 'Case_no', fromJson: safeString, defaultValue: "")
  final String caseNo;
  @JsonKey(name: 'IP_address', fromJson: safeString, defaultValue: "")
  final String ipAddress;
  @JsonKey(name: 'Created_By', fromJson: safeString, defaultValue: "")
  final String createdBy;
  @JsonKey(name: 'Created_On', fromJson: safeString, defaultValue: "")
  final String createdOn;
  @JsonKey(name: 'Mobile_ID', fromJson: safeString, defaultValue: "")
  final String mobileId;
  @JsonKey(name: 'Updated_By', fromJson: safeString, defaultValue: "")
  final String updatedBy;
  @JsonKey(name: 'Updated_On',fromJson: safeString,  defaultValue: "")
  final String updatedOn;
  @JsonKey(name: 'SourceID', fromJson: safeString, defaultValue: "")
  final String sourceId;
  @JsonKey(name: 'TotalRecords', fromJson: safeInt, defaultValue: 0)
  final int totalRecords;
  @JsonKey(name: 'TotalPageSize', fromJson: safeInt, defaultValue: 0)
  final int totalPageSize;

  InfantPnc({
    required this.rowNumber,
    required this.sNo,
    required this.stateCode,
    required this.districtCode,
    required this.ruralUrban,
    required this.healthBlockCode,
    required this.talukaCode,
    required this.healthFacilityType,
    required this.healthFacilityCode,
    required this.healthSubFacilityCode,
    required this.villageCode,
    required this.financialYr,
    required this.financialYear,
    required this.registrationNo,
    required this.idNo,
    required this.infantRegistration,
    required this.pncNo,
    required this.pncType,
    required this.pncDate,
    required this.infantWeight,
    required this.dangerSignInfant,
    required this.dangerSignInfantOther,
    required this.dangerSignInfantLength,
    required this.referralFacilityInfant,
    required this.referralFacilityIDInfant,
    required this.referralLocationOtherInfant,
    required this.infantDeath,
    required this.placeOfDeath,
    required this.infantDeathDate,
    required this.infantDeathReason,
    required this.infantDeathReasonOther,
    required this.infantDeathReasonLength,
    required this.remarks,
    required this.anmId,
    required this.ashaId,
    required this.caseNo,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.mobileId,
    required this.updatedBy,
    required this.updatedOn,
    required this.sourceId,
    required this.totalRecords,
    required this.totalPageSize,
  });

  factory InfantPnc.fromJson(Map<String, dynamic> json) => _$InfantPncFromJson(json);
  Map<String, dynamic> toJson() => _$InfantPncToJson(this);
}

@JsonSerializable()
class Message {
  @JsonKey(defaultValue: "")
  final String status;
  @JsonKey(name: 'status_code', defaultValue: "")
  final String statusCode;
  @JsonKey(defaultValue: "")
  final String msg;

  Message({required this.status, required this.statusCode, required this.msg});

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
  Map<String, dynamic> toJson() => _$MessageToJson(this);
}

@JsonSerializable()
class Result {
  @JsonKey(defaultValue: '')
  final String count;
  @JsonKey(name: 'total_records', defaultValue: '')
  final String totalRecords;

  Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
int safeInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

bool safeBool(dynamic value) {
  if (value == null) return false;
  if (value is bool) return value;
  if (value is int) return value == 1;
  if (value is String) return value == "1" || value.toLowerCase() == "true";
  return false;
}

String safeString(dynamic value) {
  if (value == null) return "";
  return value.toString();
}