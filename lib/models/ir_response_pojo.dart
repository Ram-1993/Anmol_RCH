import 'package:json_annotation/json_annotation.dart';

part 'ir_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class IRResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  IRResponsePojo({
    required this.message,
    required this.result,
    required this.data,
  });

  factory IRResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$IRResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$IRResponsePojoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(defaultValue: [])
  final List<MotherInfant> motherInfant;

  const Data({this.motherInfant = const []});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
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

  @JsonKey(name: 'total_records', defaultValue: "")
  final String totalRecords;

  const Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class MotherInfant {
  @JsonKey(name: 'RowNumber', defaultValue: "")
  final String rowNumber;

  @JsonKey(name: 'SNo', defaultValue: "")
  final String sNo;

  @JsonKey(name: 'State_Code', defaultValue: "")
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
  @JsonKey(name: 'Infant_Id', defaultValue: "")
  final String infantId;

  @JsonKey(name: 'Infant_No', defaultValue: "")
  final String infantNo;

  @JsonKey(name: 'Infant_Name', defaultValue: "")
  final String infantName;

  @JsonKey(name: 'Infant_Term', defaultValue: "")
  final String infantTerm;
  @JsonKey(name: 'Baby_Cried_Immediately_At_Birth', defaultValue: "")
  final String babyCriedImmediatelyAtBirth;
  @JsonKey(name: 'Resucitation_Done', defaultValue: "")
  final String reSucitationDone;
  @JsonKey(name: 'Any_Defect_Seen_At_Birth', defaultValue: "")
  final String anyDefectSeenAtBirth;
  @JsonKey(name: 'Gender_Infant', defaultValue: "")
  final String genderInfant;
  @JsonKey(name: 'Weight', defaultValue: "")
  final String weight;
  @JsonKey(name: 'Breast_Feeding', defaultValue: "")
  final String breastFeeding;
  @JsonKey(name: 'OPV_Date', defaultValue: "")
  final String oPVDate;
  @JsonKey(name: 'BCG_Date', defaultValue: "")
  final String bCGDate;
  @JsonKey(name: 'HEP_B_Date', defaultValue: "")
  final String hEPBDate;
  @JsonKey(name: 'Vit_K_Date', defaultValue: "")
  final String vitKDate;

  @JsonKey(name: 'ANM_ID', defaultValue: "")
  final String aNMId;
  @JsonKey(name: 'ASHA_ID', defaultValue: "")
  final String aSHAId;
  @JsonKey(name: 'Case_no', defaultValue: "")
  final String caseNo;
  @JsonKey(name: 'IP_address', defaultValue: "")
  final String iPAddress;

  @JsonKey(name: 'Created_By', defaultValue: "")
  final String createdBy;
  @JsonKey(name: 'Created_On', defaultValue: "")
  final String createdOn;
  @JsonKey(name: 'Inj_Corticosteriods_Given', defaultValue: "")
  final String injCorticosteriodsGiven;
  @JsonKey(name: 'Higher_Facility', defaultValue: "")
  final String higherFacility;

  @JsonKey(name: 'Mobile_ID', defaultValue: "")
  final String mobileId;
  @JsonKey(name: 'Updated_By', defaultValue: "")
  final String updatedBy;
  @JsonKey(name: 'Updated_On', defaultValue: "")
  final String updatedOn;
  @JsonKey(name: 'SourceID', defaultValue: "")
  final String sourceId;

  @JsonKey(name: 'TotalRecords', defaultValue: "")
  final String totalRecords;
  @JsonKey(name: 'TotalPageSize', defaultValue: "")
  final String totalPageSize;
  @JsonKey(name: 'HBIG_Date', defaultValue: "")
  final String hBIGDate;

  const MotherInfant({
    required this.infantNo,
    required this.infantName,
    required this.infantTerm,
    required this.babyCriedImmediatelyAtBirth,
    required this.reSucitationDone,
    required this.anyDefectSeenAtBirth,
    required this.genderInfant,
    required this.weight,
    required this.breastFeeding,
    required this.oPVDate,
    required this.bCGDate,
    required this.hEPBDate,
    required this.vitKDate,
    required this.aNMId,
    required this.aSHAId,
    required this.caseNo,
    required this.iPAddress,
    required this.createdBy,
    required this.createdOn,
    required this.injCorticosteriodsGiven,
    required this.higherFacility,
    required this.mobileId,
    required this.updatedBy,
    required this.updatedOn,
    required this.sourceId,
    required this.totalRecords,
    required this.totalPageSize,
    required this.hBIGDate,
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
    required this.infantId,
  });

  factory MotherInfant.fromJson(Map<String, dynamic> json) =>
      _$MotherInfantFromJson(json);

  Map<String, dynamic> toJson() => _$MotherInfantToJson(this);
}
