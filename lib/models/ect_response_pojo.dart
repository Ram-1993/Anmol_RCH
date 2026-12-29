import 'package:json_annotation/json_annotation.dart';

part 'ect_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class EctResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  EctResponsePojo({this.message, this.result, this.data});

  factory EctResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$EctResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$EctResponsePojoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: "ec_tracking")
  final List<EcTrackingData> ecTracking;

  Data({required this.ecTracking});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class EcTrackingData {
  @JsonKey(name: 'RowNumber', defaultValue: 0)
  final int rowNumber;

  @JsonKey(name: 'SNO', defaultValue: 0)
  final int sno;

  @JsonKey(name: 'State_Code', defaultValue: 0)
  final int stateCode;

  @JsonKey(name: 'District_Code', defaultValue: 0)
  final int districtCode;

  @JsonKey(name: 'Rural_Urban', defaultValue: "")
  final String ruralUrban;

  @JsonKey(name: 'HealthBlock_Code', defaultValue: 0)
  final int healthBlockCode;

  @JsonKey(name: 'Taluka_Code', defaultValue: "")
  final String talukaCode;

  @JsonKey(name: 'HealthFacility_Type', defaultValue: 0)
  final int healthFacilityType;

  @JsonKey(name: 'HealthFacility_Code', defaultValue: 0)
  final int healthFacilityCode;

  @JsonKey(name: 'HealthSubFacility_Code', defaultValue: 0)
  final int healthSubFacilityCode;

  @JsonKey(name: 'Village_Code', defaultValue: 0)
  final int villageCode;

  @JsonKey(name: 'Financial_Yr', defaultValue: "")
  final String financialYr;

  @JsonKey(name: 'Financial_Year', defaultValue: 0)
  final int financialYear;

  @JsonKey(name: 'Registration_no', defaultValue: 0)
  final int registrationNo;

  @JsonKey(name: 'ID_No', defaultValue: "")
  final String? idNo;

  @JsonKey(name: 'VisitDate', defaultValue: "")
  final String visitDate;

  @JsonKey(name: 'Visit_No', defaultValue: 0)
  final int visitNo;

  @JsonKey(name: 'Method', defaultValue: "")
  final String method;

  @JsonKey(name: 'Other', defaultValue: "")
  final String other;

  @JsonKey(name: 'ANM_ID', defaultValue: 0)
  final int anmId;

  @JsonKey(name: 'ASHA_ID', defaultValue: 0)
  final int ashaId;

  @JsonKey(name: 'Case_no', defaultValue: 0)
  final int caseNo;

  @JsonKey(name: 'IP_address', defaultValue: "")
  final String ipAddress;

  @JsonKey(name: 'Created_By', defaultValue: 0)
  final int createdBy;

  @JsonKey(name: 'Created_On', defaultValue: "")
  final String createdOn;

  @JsonKey(name: 'Pregnant', defaultValue: "")
  final String pregnant;

  @JsonKey(name: 'Pregnant_test', defaultValue: "")
  final String pregnantTest;

  @JsonKey(name: 'Mobile_ID', defaultValue: 0)
  final int mobileId;

  @JsonKey(name: 'Updated_By', defaultValue: 0)
  final int? updatedBy;

  @JsonKey(name: 'Updated_On', defaultValue: "")
  final String? updatedOn;

  @JsonKey(name: 'SourceID', defaultValue: 0)
  final int sourceId;

  @JsonKey(name: 'Method_recd_date')
  final String? methodRecdDate;

  @JsonKey(name: 'TotalRecords', defaultValue: 0)
  final int totalRecords;

  @JsonKey(name: 'TotalPageSize', defaultValue: 0)
  final int totalPageSize;

  EcTrackingData({
    required this.rowNumber,
    required this.sno,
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
    this.idNo,
    required this.visitDate,
    required this.visitNo,
    required this.method,
    required this.other,
    required this.anmId,
    required this.ashaId,
    required this.caseNo,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.pregnant,
    required this.pregnantTest,
    required this.mobileId,
    this.updatedBy,
    this.updatedOn,
    required this.sourceId,
    this.methodRecdDate,
    required this.totalRecords,
    required this.totalPageSize,
  });

  /// From JSON
  factory EcTrackingData.fromJson(Map<String, dynamic> json) =>
      _$EcTrackingDataFromJson(json);

  /// To JSON
  Map<String, dynamic> toJson() => _$EcTrackingDataToJson(this);
}

@JsonSerializable()
class Message {
  final String? status;
  @JsonKey(name: "status_code")
  final String? statusCode;
  final String? msg;

  Message({this.status, this.statusCode, this.msg});

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);
}

@JsonSerializable()
class Result {
  final String? count;
  @JsonKey(name: "total_records")
  final String? totalRecords;

  Result({this.count, this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
