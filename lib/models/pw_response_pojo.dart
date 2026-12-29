import 'package:json_annotation/json_annotation.dart';

part 'pw_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class PwResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  PwResponsePojo({
    required this.message,
    required this.result,
    required this.data,
  });

  factory PwResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$PwResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$PwResponsePojoToJson(this);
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
  final List<MotherRegistration> motherRegistration;

  const Data({this.motherRegistration = const []});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class MotherRegistration {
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

  @JsonKey(name: 'Register_srno', defaultValue: "")
  final String registerSrno;

  @JsonKey(name: 'Name_PW', defaultValue: "")
  final String namePw;

  @JsonKey(name: 'Name_H', defaultValue: "")
  final String nameH;

  @JsonKey(name: 'Address', defaultValue: "")
  final String address;

  @JsonKey(name: 'Registration_Date', defaultValue: "")
  final String registrationDate;

  @JsonKey(name: 'Mobile_No', defaultValue: "")
  final String mobileNo;

  @JsonKey(name: 'Mobile_Relates_To', defaultValue: "")
  final String mobileRelatesTo;

  @JsonKey(name: 'Religion_code', defaultValue: "")
  final String religionCode;

  @JsonKey(name: 'Caste', defaultValue: "")
  final String caste;

  @JsonKey(name: 'BPL_APL', defaultValue: "")
  final String bplApl;

  @JsonKey(name: 'Birth_Date', defaultValue: "")
  final String birthDate;

  @JsonKey(name: 'Age', defaultValue: "")
  final String age;

  @JsonKey(name: 'Height', defaultValue: "")
  final String height;

  @JsonKey(name: 'ANM_ID', defaultValue: "")
  final String anmId;

  @JsonKey(name: 'ASHA_ID', defaultValue: "")
  final String ashaId;

  @JsonKey(name: 'Case_no', defaultValue: "")
  final String caseNo;

  @JsonKey(name: 'IP_address', defaultValue: "")
  final String ipAddress;

  @JsonKey(name: 'Flag', defaultValue: false)
  final bool flag;

  @JsonKey(name: 'Created_By', defaultValue: "")
  final String createdBy;

  @JsonKey(name: 'Created_On', defaultValue: "")
  final String createdOn;

  @JsonKey(name: 'JSY_Beneficiary', defaultValue: "")
  final String jsyBeneficiary;

  @JsonKey(name: 'JSY_Payment_Received', defaultValue: "")
  final String jsyPaymentReceived;

  @JsonKey(name: 'Delete_Mother', defaultValue: "")
  final String deleteMother;

  @JsonKey(name: 'ReasonForDeletion', defaultValue: "")
  final String reasonForDeletion;

  @JsonKey(name: 'DeletedOn', defaultValue: "")
  final String deletedOn;

  @JsonKey(name: 'PregnancyWeeks', defaultValue: "")
  final String pregnancyWeeks;

  @JsonKey(name: 'Updated_On', defaultValue: "")
  final String updatedOn;

  @JsonKey(name: 'Updated_By', defaultValue: "")
  final String updatedBy;

  @JsonKey(name: 'CPSMS_Flag', defaultValue: "")
  final String cpsmsFlag;

  @JsonKey(name: 'Mobile_ID', defaultValue: "")
  final String mobileId;

  @JsonKey(name: 'SourceID', defaultValue: "")
  final String sourceId;

  @JsonKey(name: 'Entry_Type', defaultValue: "")
  final String entryType;

  @JsonKey(name: 'HealthIdNumber', defaultValue: "")
  final String healthIdNumber;

  @JsonKey(name: 'HealthId', defaultValue: "")
  final String healthId;

  @JsonKey(name: 'QRcode', defaultValue: "")
  final String qrCode;

  @JsonKey(name: 'TotalRecords', defaultValue: "")
  final String totalRecords;

  @JsonKey(name: 'TotalPageSize', defaultValue: "")
  final String totalPageSize;

  @JsonKey(name: 'Is_PVTG', defaultValue: "")
  final String pvtg;

  MotherRegistration({
    required this.registerSrno,
    required this.namePw,
    required this.nameH,
    required this.address,
    required this.registrationDate,
    required this.mobileNo,
    required this.mobileRelatesTo,
    required this.religionCode,
    required this.caste,
    required this.bplApl,
    required this.birthDate,
    required this.age,
    required this.height,
    required this.flag,
    required this.jsyBeneficiary,
    required this.jsyPaymentReceived,
    required this.deleteMother,
    required this.reasonForDeletion,
    required this.deletedOn,
    required this.pregnancyWeeks,
    required this.cpsmsFlag,
    required this.entryType,
    required this.healthIdNumber,
    required this.healthId,
    required this.qrCode,
    required this.pvtg,
    required this.anmId,
    required this.ashaId,
    required this.ipAddress,
    required this.mobileId,
    required this.sourceId,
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

  factory MotherRegistration.fromJson(Map<String, dynamic> json) =>
      _$MotherRegistrationFromJson(json);

  Map<String, dynamic> toJson() => _$MotherRegistrationToJson(this);
}
