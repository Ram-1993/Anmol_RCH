import 'package:json_annotation/json_annotation.dart';

part 'pw_medical_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class PwMedicalResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  PwMedicalResponsePojo({
    required this.message,
    required this.result,
    required this.data,
  });

  factory PwMedicalResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$PwMedicalResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$PwMedicalResponsePojoToJson(this);
}

@JsonSerializable()
class Message {
  final String status;
  @JsonKey(name: 'status_code', defaultValue: "")
  final String statusCode;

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
  final String count;
  @JsonKey(name: 'total_records')
  final String totalRecords;

  Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class Data {
  final List<MotherMedical> motherMedical;

  const Data({this.motherMedical = const []});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class MotherMedical {
  @JsonKey(name: 'RowNumber', defaultValue: "")
  final String rowNumber;

  @JsonKey(name: 'SNo', defaultValue: "")
  final String sNo;

  @JsonKey(name: 'state_code', defaultValue: "")
  final String stateCode;

  @JsonKey(name: 'District_Code', defaultValue: "")
  final String districtCode;

  @JsonKey(name: 'Rural_Urban', defaultValue: "")
  final String ruralUrban;

  @JsonKey(name: 'HealthBlock_Code', defaultValue: "")
  final String healthBlockCode;

  @JsonKey(name: 'Taluka_Code', defaultValue: "")
  final String talukaCode;

  @JsonKey(name: 'HealthFacility_Type', defaultValue: "")
  final String healthFacilityType;

  @JsonKey(name: 'HealthFacility_Code', defaultValue: "")
  final String healthFacilityCode;

  @JsonKey(name: 'HealthSubFacility_Code', defaultValue: "")
  final String healthSubFacilityCode;

  @JsonKey(name: 'Village_Code', defaultValue: "")
  final String villageCode;

  @JsonKey(name: 'Financial_Yr', defaultValue: "")
  final String financialYr;

  @JsonKey(name: 'Financial_Year', defaultValue: "")
  final String financialYear;

  @JsonKey(name: 'Registration_no', defaultValue: "")
  final String registrationNo;

  @JsonKey(name: 'ID_No', defaultValue: "")
  final String idNo;

  @JsonKey(name: 'LMP_Date', defaultValue: "")
  final String lmpDate;

  @JsonKey(name: 'Reg_12Weeks', defaultValue: "")
  final String reg12Weeks;

  @JsonKey(name: 'EDD_Date', defaultValue: "")
  final String eddDate;

  @JsonKey(name: 'Blood_Group', defaultValue: "")
  final String bloodGroup;

  @JsonKey(name: 'Past_Illness', defaultValue: "")
  final String pastIllness;

  @JsonKey(name: 'OtherPast_Illness', defaultValue: "")
  final String otherPastIllness;

  @JsonKey(name: 'No_Of_Pregnancy', defaultValue: "")
  final String noOfPregnancy;

  @JsonKey(name: 'Last_Preg_Complication', defaultValue: "")
  final String lastPregComplication;

  @JsonKey(name: 'Other_Last_Complication', defaultValue: "")
  final String otherLastComplication;

  @JsonKey(name: 'Outcome_Last_Preg', defaultValue: "")
  final String outcomeLastPreg;

  @JsonKey(name: 'L2L_Preg_Complication', defaultValue: "")
  final String l2lPregComplication;

  @JsonKey(name: 'Other_L2L_Complication', defaultValue: "")
  final String otherL2lComplication;

  @JsonKey(name: 'Outcome_L2L_Preg', defaultValue: "")
  final String outcomeL2lPreg;

  @JsonKey(name: 'Expected_delivery_place', defaultValue: "")
  final String expectedDeliveryPlace;

  @JsonKey(name: 'Place_name', defaultValue: "")
  final String placeName;

  @JsonKey(name: 'VDRL_Test', defaultValue: "")
  final String vdrlTest;

  @JsonKey(name: 'VDRL_Date', defaultValue: "")
  final String vdrlDate;

  @JsonKey(name: 'VDRL_Result', defaultValue: "")
  final String vdrlResult;

  @JsonKey(name: 'HIV_Test', defaultValue: "")
  final String hivTest;

  @JsonKey(name: 'HIV_Date', defaultValue: "")
  final String hivDate;

  @JsonKey(name: 'ANM_ID', defaultValue: "")
  final String anmId;

  @JsonKey(name: 'ASHA_ID', defaultValue: "")
  final String ashaId;

  @JsonKey(name: 'Case_no', defaultValue: "")
  final String caseNo;

  @JsonKey(name: 'IP_address', defaultValue: "")
  final String ipAddress;

  @JsonKey(name: 'Created_By', defaultValue: "")
  final String createdBy;

  @JsonKey(name: 'Created_On', defaultValue: "")
  final String createdOn;

  @JsonKey(name: 'Last_Preg_Complication_Length', defaultValue: "")
  final String lastPregComplicationLength;

  @JsonKey(name: 'L2L_Preg_Complication_Length', defaultValue: "")
  final String l2lPregComplicationLength;

  @JsonKey(name: 'Past_Illness_Length', defaultValue: "")
  final String pastIllnessLength;

  @JsonKey(name: 'HIV_Result', defaultValue: "")
  final String hivResult;

  @JsonKey(name: 'DeliveryLocationID', defaultValue: "")
  final String deliveryLocationId;

  @JsonKey(name: 'Mobile_ID', defaultValue: "")
  final String mobileId;

  @JsonKey(name: 'Updated_By', defaultValue: "")
  final String updatedBy;

  @JsonKey(name: 'Updated_On', defaultValue: "")
  final String updatedOn;

  @JsonKey(name: 'SourceID', defaultValue: "")
  final String sourceId;

  @JsonKey(name: 'BloodGroup_Test', defaultValue: "")
  final String bloodGroupTest;

  @JsonKey(name: 'ReRegDone', defaultValue: "")
  final String reRegDone;

  @JsonKey(name: 'TotalRecords', defaultValue: "")
  final String totalRecords;

  @JsonKey(name: 'TotalPageSize', defaultValue: "")
  final String totalPageSize;

  @JsonKey(name: 'HBSAG_Test', defaultValue: "")
  final String hbsagTest;

  @JsonKey(name: 'HBSAG_Date', defaultValue: "")
  final String hbsagDate;

  @JsonKey(name: 'HBSAG_Result', defaultValue: "")
  final String hbsagResult;

  MotherMedical({
    required this.lmpDate,
    required this.reg12Weeks,
    required this.eddDate,
    required this.bloodGroup,
    required this.pastIllness,
    required this.otherPastIllness,
    required this.noOfPregnancy,
    required this.lastPregComplication,
    required this.otherLastComplication,
    required this.outcomeLastPreg,
    required this.l2lPregComplication,
    required this.otherL2lComplication,
    required this.outcomeL2lPreg,
    required this.expectedDeliveryPlace,
    required this.placeName,
    required this.vdrlTest,
    required this.vdrlDate,
    required this.vdrlResult,
    required this.hivTest,
    required this.hivDate,
    required this.anmId,
    required this.ashaId,
    required this.ipAddress,
    required this.lastPregComplicationLength,
    required this.l2lPregComplicationLength,
    required this.pastIllnessLength,
    required this.hivResult,
    required this.deliveryLocationId,
    required this.mobileId,
    required this.sourceId,
    required this.bloodGroupTest,
    required this.reRegDone,
    required this.hbsagTest,
    required this.hbsagDate,
    required this.hbsagResult,
    required this.rowNumber,
    required this.sNo,

    required this.caseNo,

    required this.createdBy,
    required this.createdOn,

    required this.updatedOn,
    required this.updatedBy,

    required this.totalRecords,
    required this.totalPageSize,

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
  });

  factory MotherMedical.fromJson(Map<String, dynamic> json) =>
      _$MotherMedicalFromJson(json);

  Map<String, dynamic> toJson() => _$MotherMedicalToJson(this);
}
