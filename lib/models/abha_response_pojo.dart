import 'package:json_annotation/json_annotation.dart';

part 'abha_response_pojo.g.dart';


@JsonSerializable(explicitToJson: true)
class AbhaResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  const AbhaResponsePojo({
    this.message,
    this.result,
    this.data,
  });

  factory AbhaResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$AbhaResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$AbhaResponsePojoToJson(this);
}


@JsonSerializable()
class Message {
  final String status;

  @JsonKey(name: 'status_code', defaultValue: '')
  final String statusCode;

  @JsonKey(name: 'msg', defaultValue: '')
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
  @JsonKey(name: 'count', defaultValue: '')
  final String count;

  @JsonKey(name: 'total_records', defaultValue: '')
  final String totalRecords;

  const Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(defaultValue: [])
  final List<AbhaRegistration> abhaRegistration;

  const Data({this.abhaRegistration= const []});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class AbhaRegistration {
  @JsonKey(name: 'RowNumber', defaultValue: '')
  final String rowNumber;

  @JsonKey(name: 'State_Code', defaultValue: '')
  final String stateCode;

  @JsonKey(name: 'District_Code', defaultValue: '')
  final String districtCode;

  @JsonKey(name: 'HealthBlock_Code', defaultValue: '')
  final String healthBlockCode;

  @JsonKey(name: 'Taluka_Code', defaultValue: '')
  final String talukaCode;

  @JsonKey(name: 'HealthFacility_Code', defaultValue: '')
  final String healthFacilityCode;

  @JsonKey(name: 'HealthSubFacility_Code', defaultValue: '')
  final String healthSubFacilityCode;

  @JsonKey(name: 'Village_Code', defaultValue: '')
  final String villageCode;

  @JsonKey(name: 'Registration_no', defaultValue: '')
  final String registrationNo;

  @JsonKey(name: 'Case_no', defaultValue: '')
  final String caseNo;

  @JsonKey(name: 'HealthId', defaultValue: '')
  final String healthId;

  @JsonKey(name: 'HealthIdNumber', defaultValue: '')
  final String healthIdNumber;

  @JsonKey(name: 'Name_PW', defaultValue: '')
  final String namePW;

  @JsonKey(name: 'Birth_Date', defaultValue: '')
  final String birthDate;

  @JsonKey(name: 'Address', defaultValue: '')
  final String address;

  @JsonKey(name: 'Registration_Date', defaultValue: '')
  final String registrationDate;

  @JsonKey(name: 'IP_address', defaultValue: '')
  final String ipAddress;

  @JsonKey(name: 'Created_By', defaultValue: '')
  final String createdBy;

  @JsonKey(name: 'Created_On', defaultValue: '')
  final String createdOn;

  @JsonKey(name: 'Is_Consent_given', defaultValue: '')
  final String isConsentGiven;

  @JsonKey(name: 'HID_linked_date', defaultValue: '')
  final String hidLinkedDate;

  @JsonKey(name: 'Name_as_ABHA', defaultValue: '')
  final String nameAsAbha;

  @JsonKey(name: 'DOB_as_ABHA', defaultValue: '')
  final String dobAsAbha;

  @JsonKey(name: 'Mobile_no_as_ABHA', defaultValue: '')
  final String mobileNoAsAbha;

  @JsonKey(name: 'Name_match_score_as_ABHA', defaultValue: '')
  final String nameMatchScoreAsAbha;

  @JsonKey(name: 'Approved_ABHA_Logic', defaultValue: '')
  final String approvedAbhaLogic;

  @JsonKey(name: 'SourceID', defaultValue: '')
  final String sourceId;

  @JsonKey(name: 'TotalRecords', defaultValue: '')
  final String totalRecords;

  @JsonKey(name: 'TotalPageSize', defaultValue: '')
  final String totalPageSize;

  @JsonKey(name: 'state_code_rch', defaultValue: '')
  final String stateCodeRch;

  @JsonKey(name: 'district_code_rch', defaultValue: '')
  final String districtCodeRch;

  @JsonKey(name: 'healthblock_code_rch', defaultValue: '')
  final String healthblockCodeRch;

  @JsonKey(name: 'healthfacility_code_rch', defaultValue: '')
  final String healthfacilityCodeRch;

  @JsonKey(name: 'healthsubfacility_code_rch', defaultValue: '')
  final String healthsubfacilityCodeRch;

  @JsonKey(name: 'village_code_rch', defaultValue: '')
  final String villageCodeRch;

  const AbhaRegistration({
    required this.rowNumber,
    required this.stateCode,
    required this.districtCode,
    required this.healthBlockCode,
    required this.talukaCode,
    required this.healthFacilityCode,
    required this.healthSubFacilityCode,
    required this.villageCode,
    required this.registrationNo,
    required this.caseNo,
    required this.healthId,
    required this.healthIdNumber,
    required this.namePW,
    required this.birthDate,
    required this.address,
    required this.registrationDate,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.isConsentGiven,
    required this.hidLinkedDate,
    required this.nameAsAbha,
    required this.dobAsAbha,
    required this.mobileNoAsAbha,
    required this.nameMatchScoreAsAbha,
    required this.approvedAbhaLogic,
    required this.sourceId,
    required this.totalRecords,
    required this.totalPageSize,
    required this.stateCodeRch,
    required this.districtCodeRch,
    required this.healthblockCodeRch,
    required this.healthfacilityCodeRch,
    required this.healthsubfacilityCodeRch,
    required this.villageCodeRch,
  });

  factory AbhaRegistration.fromJson(Map<String, dynamic> json) =>
      _$AbhaRegistrationFromJson(json);

  Map<String, dynamic> toJson() => _$AbhaRegistrationToJson(this);
}
T? safeParse<T>(dynamic input, T Function(Map<String, dynamic>) parser) {
  if (input is Map<String, dynamic>) {
    return parser(input);
  }
  return null;
}