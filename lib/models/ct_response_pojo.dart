import 'package:json_annotation/json_annotation.dart';

part 'ct_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class CTResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  CTResponsePojo({this.message, this.result, this.data});

  factory CTResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$CTResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$CTResponsePojoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: "child_tracking", defaultValue: [])
  final List<ChildTrackingList> childTracking;

  Data({required this.childTracking});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Message {
  @JsonKey(name: "status", defaultValue: '')
  final String status;
  @JsonKey(name: "status_code", defaultValue: '')
  final String statusCode;
  @JsonKey(name: "msg", defaultValue: '')
  final String msg;

  Message({required this.status, required this.statusCode, required this.msg});

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);
}

@JsonSerializable()
class Result {
  @JsonKey(name: "count", defaultValue: '')
  final String count;
  @JsonKey(name: "total_records", defaultValue: '')
  final String totalRecords;

  Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class ChildTrackingList {
  @JsonKey(name: "RowNumber", fromJson: safeString, defaultValue: '')
  final String rowNumber;

  @JsonKey(name: "SNo",fromJson: safeString,  defaultValue: '')
  final String sNo;

  @JsonKey(name: "State_Code", fromJson: safeString, defaultValue: '')
  final String stateCode;

  @JsonKey(name: "District_Code", fromJson: safeString, defaultValue: '')
  final String districtCode;

  @JsonKey(name: "Rural_Urban",fromJson: safeString,  defaultValue: '')
  final String ruralUrban;

  @JsonKey(name: "HealthBlock_Code", fromJson: safeString, defaultValue: '')
  final String healthBlockCode;

  @JsonKey(name: "Taluka_Code", fromJson: safeString, defaultValue: '')
  final String talukaCode;

  @JsonKey(name: "HealthFacility_Type", fromJson: safeString, defaultValue: '')
  final String healthFacilityType;

  @JsonKey(name: "HealthFacility_Code", fromJson: safeString, defaultValue: '')
  final String healthFacilityCode;

  @JsonKey(name: "HealthSubFacility_Code", fromJson: safeString, defaultValue: '')
  final String healthSubFacilityCode;

  @JsonKey(name: "Village_Code", fromJson: safeString, defaultValue: '')
  final String villageCode;

  @JsonKey(name: "Registration_no", fromJson: safeString, defaultValue: '')
  final String registrationNo;

  @JsonKey(name: "Immu_code", fromJson: safeString, defaultValue: '')
  final String immuCode;

  @JsonKey(name: "Immu_date", fromJson: safeString, defaultValue: '')
  final String immuDate;

  @JsonKey(name: "Immu_Source", fromJson: safeString, defaultValue: '')
  final String immuSource;

  @JsonKey(name: "AEFI_Serious",fromJson: safeString,  defaultValue: '')
  final String aefiSerious;

  @JsonKey(name: "Serious_Reason",fromJson: safeString,  defaultValue: '')
  final String seriousReason;

  @JsonKey(name: "Vac_Name", fromJson: safeString, defaultValue: '')
  final String vacName;

  @JsonKey(name: "Vac_batch", fromJson: safeString, defaultValue: '')
  final String vacBatch;

  @JsonKey(name: "Vac_exp_date", fromJson: safeString, defaultValue: '')
  final String vacExpDate;

  @JsonKey(name: "Vac_manuf",fromJson: safeString,  defaultValue: '')
  final String vacManuf;

  @JsonKey(name: "ANM_ID", fromJson: safeString, defaultValue: '')
  final String anmId;

  @JsonKey(name: "ASHA_ID", fromJson: safeString, defaultValue: '')
  final String ashaId;

  @JsonKey(name: "IP_address", fromJson: safeString, defaultValue: '')
  final String ipAddress;

  @JsonKey(name: "Created_by", fromJson: safeString, defaultValue: '')
  final String createdBy;

  @JsonKey(name: "Created_On", fromJson: safeString, defaultValue: '')
  final String createdOn;

  @JsonKey(name: "Remarks", fromJson: safeString, defaultValue: '')
  final String remarks;

  @JsonKey(name: "Reason_closure", fromJson: safeString, defaultValue: '')
  final String reasonClosure;

  @JsonKey(name: "Death_reason", fromJson: safeString, defaultValue: '')
  final String deathReason;

  @JsonKey(name: "Other_Death_reason", fromJson: safeString, defaultValue: '')
  final String otherDeathReason;

  @JsonKey(name: "Closure_Remarks", fromJson: safeString, defaultValue: '')
  final String closureRemarks;

  @JsonKey(name: "NonSerious_Reason", fromJson: safeString, defaultValue: '')
  final String nonSeriousReason;

  @JsonKey(name: "Fully_Immunized", fromJson: safeString, defaultValue: '')
  final String fullyImmunized;

  @JsonKey(name: "Received_AllVaccines", fromJson: safeString, defaultValue: '')
  final String receivedAllVaccines;

  @JsonKey(name: "DeathPlace", fromJson: safeString, defaultValue: '')
  final String deathPlace;

  @JsonKey(name: "DeathDate", fromJson: safeString, defaultValue: '')
  final String deathDate;

  @JsonKey(name: "Mobile_ID", fromJson: safeString, defaultValue: '')
  final String mobileId;

  @JsonKey(name: "Updated_By", fromJson: safeString, defaultValue: '')
  final String updatedBy;

  @JsonKey(name: "Updated_On", fromJson: safeString, defaultValue: '')
  final String updatedOn;

  @JsonKey(name: "ID_No", fromJson: safeString, defaultValue: '')
  final String idNo;

  @JsonKey(name: "SourceID", fromJson: safeString, defaultValue: '')
  final String sourceId;

  @JsonKey(name: "Case_closure", fromJson: safeString, defaultValue: '')
  final String caseClosure;

  @JsonKey(name: "Reason_closure_Other", fromJson: safeString, defaultValue: '')
  final String reasonClosureOther;

  @JsonKey(name: "Del_Update_date", fromJson: safeString, defaultValue: '')
  final String delUpdateDate;

  @JsonKey(name: "TotalRecords", fromJson: safeString, defaultValue: '')
  final String totalRecords;

  @JsonKey(name: "TotalPageSize", fromJson: safeString, defaultValue: '')
  final String totalPageSize;

  const ChildTrackingList({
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
    required this.registrationNo,
    required this.immuCode,
    required this.immuDate,
    required this.immuSource,
    required this.aefiSerious,
    required this.seriousReason,
    required this.vacName,
    required this.vacBatch,
    required this.vacExpDate,
    required this.vacManuf,
    required this.anmId,
    required this.ashaId,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.remarks,
    required this.reasonClosure,
    required this.deathReason,
    required this.otherDeathReason,
    required this.closureRemarks,
    required this.nonSeriousReason,
    required this.fullyImmunized,
    required this.receivedAllVaccines,
    required this.deathPlace,
    required this.deathDate,
    required this.mobileId,
    required this.updatedBy,
    required this.updatedOn,
    required this.idNo,
    required this.sourceId,
    required this.caseClosure,
    required this.reasonClosureOther,
    required this.delUpdateDate,
    required this.totalRecords,
    required this.totalPageSize,
  });

  factory ChildTrackingList.fromJson(Map<String, dynamic> json) =>
      _$ChildTrackingListFromJson(json);

  Map<String, dynamic> toJson() => _$ChildTrackingListToJson(this);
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