import 'package:json_annotation/json_annotation.dart';

part 'mpnc_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class MPNCResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  MPNCResponsePojo({
    this.message,
    this.result,
    this.data,
  });

  factory MPNCResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$MPNCResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$MPNCResponsePojoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: 'mother_pnc', defaultValue: [])
  final List<MotherPnc> motherPnc;

  Data({required this.motherPnc});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Message {
  @JsonKey(name: 'status', defaultValue: '')
  final String status;

  @JsonKey(name: 'status_code', defaultValue: '')
  final String statusCode;

  @JsonKey(name: 'msg', defaultValue: '')
  final String msg;

  Message({
    required this.status,
    required this.statusCode,
    required this.msg,
  });

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);
  Map<String, dynamic> toJson() => _$MessageToJson(this);
}

@JsonSerializable()
class Result {
  @JsonKey(name: 'count', defaultValue: '')
  final String count;

  @JsonKey(name: 'total_records', defaultValue: '')
  final String totalRecords;

  Result({
    required this.count,
    required this.totalRecords,
  });

  factory Result.fromJson(Map<String, dynamic> json) =>
      _$ResultFromJson(json);
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class MotherPnc {
  @JsonKey(name: 'RowNumber', fromJson: safeInt, defaultValue: 0)
  final int rowNumber;

  @JsonKey(name: 'SNo', fromJson: safeInt, defaultValue: 0)
  final int sNo;

  @JsonKey(name: 'State_Code', fromJson: safeInt, defaultValue: 0)
  final int stateCode;

  @JsonKey(name: 'District_Code', fromJson: safeString, defaultValue: "")
  final String districtCode;

  @JsonKey(name: 'Rural_Urban', fromJson: safeString, defaultValue: "")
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

  @JsonKey(name: 'PNC_No', fromJson: safeString, defaultValue: "")
  final String pncNo;

  @JsonKey(name: 'PNC_Type', fromJson: safeString, defaultValue: "")
  final String pncType;

  @JsonKey(name: 'PNC_Date', fromJson: safeString, defaultValue: "")
  final String pncDate;

  @JsonKey(name: 'No_of_IFA_Tabs_given_to_mother', fromJson: safeString, defaultValue: "")
  final String noOfIfaTabsGivenToMother;

  @JsonKey(name: 'DangerSign_Mother', fromJson: safeString, defaultValue: "")
  final String dangerSignMother;

  @JsonKey(name: 'DangerSign_Mother_Other', fromJson: safeString, defaultValue: "")
  final String dangerSignMotherOther;

  @JsonKey(name: 'ReferralFacility_Mother', fromJson: safeString, defaultValue: "")
  final String referralFacilityMother;

  @JsonKey(name: 'ReferralFacilityID_Mother', fromJson: safeString, defaultValue: "")
  final String referralFacilityIdMother;

  @JsonKey(name: 'ReferralLoationOther_Mother', fromJson: safeString, defaultValue: "")
  final String referralLoationOtherMother;

  @JsonKey(name: 'PPC', fromJson: safeString, defaultValue: "")
  final String ppc;

  @JsonKey(name: 'OtherPPC_Method', fromJson: safeString, defaultValue: "")
  final String otherPpcMethod;

  @JsonKey(name: 'Mother_Death',fromJson: safeBool, defaultValue: false)
  final bool motherDeath;

  @JsonKey(name: 'Place_of_death', fromJson: safeString,defaultValue: "")
  final String placeOfDeath;

  @JsonKey(name: 'Mother_Death_Date', fromJson: safeString,defaultValue: "")
  final String motherDeathDate;

  @JsonKey(name: 'Mother_Death_Reason',fromJson: safeString, defaultValue: "")
  final String motherDeathReason;

  @JsonKey(name: 'Mother_Death_Reason_Other', fromJson: safeString,defaultValue: "")
  final String motherDeathReasonOther;

  @JsonKey(name: 'Remarks', fromJson: safeString,defaultValue: "")
  final String remarks;

  @JsonKey(name: 'ANM_ID',fromJson: safeString, defaultValue: "")
  final String anmId;

  @JsonKey(name: 'ASHA_ID', fromJson: safeString,defaultValue: "")
  final String ashaId;

  @JsonKey(name: 'Case_no', fromJson: safeString,defaultValue: "")
  final String caseNo;

  @JsonKey(name: 'Created_On', fromJson: safeString,defaultValue: "")
  final String createdOn;

  @JsonKey(name: 'Mobile_ID', fromJson: safeString,defaultValue: "")
  final String mobileId;

  MotherPnc({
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
    required this.pncNo,
    required this.pncType,
    required this.pncDate,
    required this.noOfIfaTabsGivenToMother,
    required this.dangerSignMother,
    required this.dangerSignMotherOther,
    required this.referralFacilityMother,
    required this.referralFacilityIdMother,
    required this.referralLoationOtherMother,
    required this.ppc,
    required this.otherPpcMethod,
    required this.motherDeath,
    required this.placeOfDeath,
    required this.motherDeathDate,
    required this.motherDeathReason,
    required this.motherDeathReasonOther,
    required this.remarks,
    required this.anmId,
    required this.ashaId,
    required this.caseNo,
    required this.createdOn,
    required this.mobileId,
  });

  factory MotherPnc.fromJson(Map<String, dynamic> json) =>
      _$MotherPncFromJson(json);

  Map<String, dynamic> toJson() => _$MotherPncToJson(this);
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
