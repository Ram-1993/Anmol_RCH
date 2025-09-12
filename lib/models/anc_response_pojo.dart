import 'package:json_annotation/json_annotation.dart';

part 'anc_response_pojo.g.dart';

@JsonSerializable()
class AncResponsePojo {
  @JsonKey(name: 'message')
  final Message? message;

  @JsonKey(name: 'result')
  final Result? result;

  @JsonKey(name: 'data')
  final Data? data;

  const AncResponsePojo({
    this.message,
    this.result,
    this.data,
  });

  factory AncResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$AncResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$AncResponsePojoToJson(this);
}


@JsonSerializable()
class Data {
  @JsonKey(name: 'mother_anc', defaultValue: [])
  final List<MotherAnc> motherAnc;

  const Data({required this.motherAnc});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Message {
  @JsonKey(name: 'status', defaultValue: "")
  final String status;

  @JsonKey(name: 'State_Code', defaultValue: "")
  final String statusCode;

  @JsonKey(name: 'msg', defaultValue: "")
  final String msg;

  const Message({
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
  @JsonKey(name: 'count', defaultValue: "")
  final String count;

  @JsonKey(name: 'total_records', defaultValue: "")
  final String totalRecords;

  const Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class MotherAnc {
  @JsonKey(name: 'RowNumber', fromJson: safeInt, defaultValue: 0)
  final int rowNumber;

  @JsonKey(name: 'SNo', fromJson: safeInt, defaultValue: 0)
  final int sNo;

  @JsonKey(name: 'state_code', fromJson: safeString, defaultValue: "")
  final String stateCode;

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

  @JsonKey(
    name: 'HealthSubFacility_Code',
    fromJson: safeString,
    defaultValue: "",
  )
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

  @JsonKey(name: 'ANC_No', fromJson: safeString, defaultValue: "")
  final String ancNo;

  @JsonKey(name: 'ANC_Type', fromJson: safeString, defaultValue: "")
  final String ancType;

  @JsonKey(name: 'ANC_Date', fromJson: safeString, defaultValue: "")
  final String ancDate;

  @JsonKey(name: 'Pregnancy_Month', fromJson: safeString, defaultValue: "")
  final String pregnancyMonth;

  @JsonKey(name: 'Abortion_IfAny', fromJson: safeBool, defaultValue: false)
  final bool abortionIfAny;

  @JsonKey(name: 'Abortion_Type', fromJson: safeString, defaultValue: "")
  final String abortionType;

  @JsonKey(name: 'Abortion_Preg_Weeks', fromJson: safeString, defaultValue: "")
  final String abortionPregWeeks;

  @JsonKey(
    name: 'Induced_Indicate_Facility',
    fromJson: safeString,
    defaultValue: "",
  )
  final String inducedIndicateFacility;

  @JsonKey(name: 'Weight', fromJson: safeString, defaultValue: "")
  final String weight;

  @JsonKey(name: 'BP_Systolic', fromJson: safeString, defaultValue: "")
  final String bpSystolic;

  @JsonKey(name: 'BP_Distolic', fromJson: safeString, defaultValue: "")
  final String bpDiastolic;

  @JsonKey(name: 'Odema_Feet', fromJson: safeString, defaultValue: "")
  final String odemaFeet;

  @JsonKey(name: 'Hb_gm', fromJson: safeString, defaultValue: "")
  final String hbGm;

  @JsonKey(name: 'Urine_Albumin', fromJson: safeString, defaultValue: "")
  final String urineAlbumin;

  @JsonKey(name: 'Urine_Sugar', fromJson: safeString, defaultValue: "")
  final String urineSugar;

  @JsonKey(name: 'Blood_Sugar_Fasting',fromJson: safeString, defaultValue: "")
  final String bloodSugarFasting;

  @JsonKey(
    name: 'Blood_Sugar_Post_Prandial',
    fromJson: safeString,
    defaultValue: "",
  )
  final String bloodSugarPostPrandial;

  @JsonKey(name: 'TT1_Date', fromJson: safeString, defaultValue: "")
  final String tt1Date;

  @JsonKey(name: 'TT2_Date', fromJson: safeString, defaultValue: "")
  final String tt2Date;

  @JsonKey(name: 'TTB_Date', fromJson: safeString, defaultValue: "")
  final String ttbDate;

  @JsonKey(name: 'FA_Given', fromJson: safeString, defaultValue: "")
  final String faGiven;

  @JsonKey(name: 'IFA_Given', fromJson: safeString, defaultValue: "")
  final String ifaGiven;

  @JsonKey(name: 'Abdoman_FH', fromJson: safeString, defaultValue: "")
  final String abdomanFh;

  @JsonKey(name: 'Abdoman_FHS', fromJson: safeString, defaultValue: "")
  final String abdomanFhs;

  @JsonKey(name: 'Abdoman_FP', fromJson: safeString, defaultValue: "")
  final String abdomanFp;

  @JsonKey(name: 'Foetal_Movements', fromJson: safeString, defaultValue: "")
  final String foetalMovements;

  @JsonKey(name: 'Symptoms_High_Risk', fromJson: safeString, defaultValue: "")
  final String symptomsHighRisk;

  @JsonKey(name: 'Referral_Date', fromJson: safeString, defaultValue: "")
  final String referralDate;

  @JsonKey(name: 'Referral_facility', fromJson: safeString, defaultValue: "")
  final String referralFacility;

  @JsonKey(name: 'Referral_location', fromJson: safeString, defaultValue: "")
  final String referralLocation;

  @JsonKey(name: 'Maternal_Death', fromJson: safeBool, defaultValue: false)
  final bool maternalDeath;

  @JsonKey(name: 'Death_Date', fromJson: safeString, defaultValue: "")
  final String deathDate;

  @JsonKey(name: 'Death_Reason', fromJson: safeString, defaultValue: "")
  final String deathReason;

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

  @JsonKey(name: 'Abortion_date', fromJson: safeString, defaultValue: "")
  final String abortionDate;

  @JsonKey(name: 'Urine_Test', fromJson: safeString, defaultValue: "")
  final String urineTest;

  @JsonKey(name: 'BloodSugar_Test', fromJson: safeString, defaultValue: "")
  final String bloodSugarTest;

  @JsonKey(name: 'TT_Date', fromJson: safeString, defaultValue: "")
  final String ttDate;

  @JsonKey(name: 'TT_Code', fromJson: safeString, defaultValue: "")
  final String ttCode;

  @JsonKey(name: 'PPMC', fromJson: safeString, defaultValue: "")
  final String ppmc;

  @JsonKey(name: 'Other', fromJson: safeString, defaultValue: "")
  final String other;

  @JsonKey(
    name: 'Symptoms_High_Risk_Length',
    fromJson: safeString,
    defaultValue: "",
  )
  final String symptomsHighRiskLength;

  @JsonKey(name: 'Death_Reason_Length', fromJson: safeString, defaultValue: "")
  final String deathReasonLength;

  @JsonKey(
    name: 'Other_Symptoms_High_Risk',
    fromJson: safeString,
    defaultValue: "",
  )
  final String otherSymptomsHighRisk;

  @JsonKey(name: 'DeliveryLocationID', fromJson: safeString, defaultValue: "")
  final String deliveryLocationId;

  @JsonKey(name: 'FacilityPlaceANCDone', fromJson: safeString, defaultValue: "")
  final String facilityPlaceAncDone;

  @JsonKey(
    name: 'FacilityLocationIDANCDone',
    fromJson: safeString,
    defaultValue: "",
  )
  final String facilityLocationIdAncDone;

  @JsonKey(
    name: 'FacilityLocationANCDone',
    fromJson: safeString,
    defaultValue: "",
  )
  final String facilityLocationAncDone;

  @JsonKey(name: 'Mobile_ID', fromJson: safeString, defaultValue: "")
  final String mobileId;

  @JsonKey(name: 'Updated_By', fromJson: safeString, defaultValue: "")
  final String updatedBy;

  @JsonKey(name: 'Updated_On', fromJson: safeString, defaultValue: "")
  final String updatedOn;

  @JsonKey(name: 'SourceID', fromJson: safeString, defaultValue: "")
  final String sourceId;

  @JsonKey(name: 'ReRegDone', fromJson: safeString, defaultValue: "")
  final String reRegDone;

  @JsonKey(name: 'TotalRecords', fromJson: safeString, defaultValue: "")
  final String totalRecords;

  @JsonKey(name: 'TotalPageSize', fromJson: safeString, defaultValue: "")
  final String totalPageSize;

  const MotherAnc({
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
    required this.ancNo,
    required this.ancType,
    required this.ancDate,
    required this.pregnancyMonth,
    required this.abortionIfAny,
    required this.abortionType,
    required this.abortionPregWeeks,
    required this.inducedIndicateFacility,
    required this.weight,
    required this.bpSystolic,
    required this.bpDiastolic,
    required this.odemaFeet,
    required this.hbGm,
    required this.urineAlbumin,
    required this.urineSugar,
    required this.bloodSugarFasting,
    required this.bloodSugarPostPrandial,
    required this.tt1Date,
    required this.tt2Date,
    required this.ttbDate,
    required this.faGiven,
    required this.ifaGiven,
    required this.abdomanFh,
    required this.abdomanFhs,
    required this.abdomanFp,
    required this.foetalMovements,
    required this.symptomsHighRisk,
    required this.referralDate,
    required this.referralFacility,
    required this.referralLocation,
    required this.maternalDeath,
    required this.deathDate,
    required this.deathReason,
    required this.anmId,
    required this.ashaId,
    required this.caseNo,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.abortionDate,
    required this.urineTest,
    required this.bloodSugarTest,
    required this.ttDate,
    required this.ttCode,
    required this.ppmc,
    required this.other,
    required this.symptomsHighRiskLength,
    required this.deathReasonLength,
    required this.otherSymptomsHighRisk,
    required this.deliveryLocationId,
    required this.facilityPlaceAncDone,
    required this.facilityLocationIdAncDone,
    required this.facilityLocationAncDone,
    required this.mobileId,
    required this.updatedBy,
    required this.updatedOn,
    required this.sourceId,
    required this.reRegDone,
    required this.totalRecords,
    required this.totalPageSize,
  });

  factory MotherAnc.fromJson(Map<String, dynamic> json) =>
      _$MotherAncFromJson(json);

  Map<String, dynamic> toJson() => _$MotherAncToJson(this);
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
