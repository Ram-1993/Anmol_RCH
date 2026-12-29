import 'package:json_annotation/json_annotation.dart';

part 'cr_response_pojo.g.dart';

@JsonSerializable()
class CRResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  CRResponsePojo({this.message, this.result, this.data});

  factory CRResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$CRResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$CRResponsePojoToJson(this);
}


@JsonSerializable()
class Message {
  final String status;
  final String status_code;
  final String msg;

  Message({required this.status, required this.status_code, required this.msg});

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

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

@JsonSerializable()
class Data {
  @JsonKey(name: 'child_registration', defaultValue: [])
  final List<ChildRegistration> childRegistration;

  Data({required this.childRegistration});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class ChildRegistration {
  @JsonKey(name: "RowNumber", defaultValue: '')
  final String rowNumber;
  @JsonKey(name: "SNo", defaultValue: '')
  final String sNo;
  @JsonKey(name: "State_Code", defaultValue: '')
  final String stateCode;
  @JsonKey(name: "District_Code", defaultValue: '')
  final String districtCode;
  @JsonKey(name: "Rural_Urban", defaultValue: '')
  final String ruralUrban;
  @JsonKey(name: "HealthBlock_Code", defaultValue: '')
  final String healthBlockCode;
  @JsonKey(name: "Taluka_Code", defaultValue: '')
  final String talukaCode;
  @JsonKey(name: "HealthFacility_Type", defaultValue: '')
  final String healthFacilityType;
  @JsonKey(name: "HealthFacility_Code", defaultValue: '')
  final String healthFacilityCode;
  @JsonKey(name: "HealthSubFacility_Code", defaultValue: '')
  final String healthSubFacilityCode;
  @JsonKey(name: "Village_Code", defaultValue: '')
  final String villageCode;
  @JsonKey(name: "Registration_no", defaultValue: '')
  final String registrationNo;
  @JsonKey(name: "Register_srno", defaultValue: '')
  final String registerSrno;
  @JsonKey(name: "Financial_Yr", defaultValue: '')
  final String financialYr;
  @JsonKey(name: "Financial_Year", defaultValue: '')
  final String financialYear;
  @JsonKey(name: "Registration_Date", defaultValue: '')
  final String registrationDate;
  @JsonKey(name: "Name_Child", defaultValue: '')
  final String nameChild;
  @JsonKey(name: "Gender", defaultValue: '')
  final String gender;
  @JsonKey(name: "Birth_Date", defaultValue: '')
  final String birthDate;
  @JsonKey(name: "Birth_place", defaultValue: '')
  final String birthPlace;
  @JsonKey(name: "Mother_Reg_no", defaultValue: '')
  final String motherRegNo;
  @JsonKey(name: "Mother_ID_No", defaultValue: '')
  final String motherIdNo;
  @JsonKey(name: "ID_No", defaultValue: '')
  final String idNo;
  @JsonKey(name: "Name_Mother", defaultValue: '')
  final String nameMother;
  @JsonKey(name: "Landline_no", defaultValue: '')
  final String landlineNo;
  @JsonKey(name: "Mobile_no", defaultValue: '')
  final String mobileNo;
  @JsonKey(name: "Address", defaultValue: '')
  final String address;
  @JsonKey(name: "Religion_code", defaultValue: '')
  final String religionCode;
  @JsonKey(name: "Caste", defaultValue: '')
  final String caste;
  @JsonKey(name: "Identity_type", defaultValue: '')
  final String identityType;
  @JsonKey(name: "Identity_number", defaultValue: '')
  final String identityNumber;
  @JsonKey(name: "ANM_ID", defaultValue: '')
  final String anmId;
  @JsonKey(name: "ASHA_ID", defaultValue: '')
  final String ashaId;
  @JsonKey(name: "IP_address", defaultValue: '')
  final String ipAddress;
  @JsonKey(name: "Created_By", defaultValue: '')
  final String createdBy;
  @JsonKey(name: "Created_On", defaultValue: '')
  final String createdOn;
  @JsonKey(name: "Delete_mother", defaultValue: '')
  final String deleteMother;
  @JsonKey(name: "ReasonForDeletion", defaultValue: '')
  final String reasonForDeletion;
  @JsonKey(name: "DeletedOn", defaultValue: '')
  final String deletedOn;
  @JsonKey(name: "Name_Father", defaultValue: '')
  final String nameFather;
  @JsonKey(name: "Mobile_Relates_To", defaultValue: '')
  final String mobileRelatesTo;
  @JsonKey(name: "Weight", defaultValue: 0.0)
  final double weight;
  @JsonKey(name: "Delivery_Location", defaultValue: '')
  final String deliveryLocation;
  @JsonKey(name: "DeliveryLocationID", defaultValue: '')
  final String deliveryLocationId;
  @JsonKey(name: "Updated_On", defaultValue: '')
  final String updatedOn;
  @JsonKey(name: "Updated_By", defaultValue: '')
  final String updatedBy;
  @JsonKey(name: "Mobile_ID", defaultValue: '')
  final String mobileId;
  @JsonKey(name: "SourceID", defaultValue: '')
  final String sourceId;
  @JsonKey(name: "Child_EID", defaultValue: '')
  final String childEid;
  @JsonKey(name: "Child_EIDT", defaultValue: '')
  final String childEidt;
  @JsonKey(name: "Child_Aadhar_No", defaultValue: '')
  final String childAadharNo;
  @JsonKey(name: "Birth_Certificate_Received", defaultValue: '')
  final String birthCertificateReceived;
  @JsonKey(name: "Entry_Type", defaultValue: '')
  final String entryType;
  @JsonKey(name: "Fully_Immunized", defaultValue: '')
  final String fullyImmunized;
  @JsonKey(name: "Received_AllVaccines", defaultValue: '')
  final String receivedAllVaccines;
  @JsonKey(name: "Birth_CertificateNo", defaultValue: '')
  final String birthCertificateNo;
  @JsonKey(name: "Case_no", defaultValue: '')
  final String caseNo;
  @JsonKey(name: "TotalRecords", defaultValue: '')
  final String totalRecords;
  @JsonKey(name: "QRcode", defaultValue: '')
  final String qrCode;
  @JsonKey(name: "TotalPageSize", defaultValue: '')
  final String totalPageSize;
  @JsonKey(name: "Is_PVTG", defaultValue: '')
  final String pvtg;
  @JsonKey(name: "HBIG_Date", defaultValue: '')
  final String hbigDate;

  ChildRegistration({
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
    required this.registerSrno,
    required this.financialYr,
    required this.financialYear,
    required this.registrationDate,
    required this.nameChild,
    required this.gender,
    required this.birthDate,
    required this.birthPlace,
    required this.motherRegNo,
    required this.motherIdNo,
    required this.idNo,
    required this.nameMother,
    required this.landlineNo,
    required this.mobileNo,
    required this.address,
    required this.religionCode,
    required this.caste,
    required this.identityType,
    required this.identityNumber,
    required this.anmId,
    required this.ashaId,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.deleteMother,
    required this.reasonForDeletion,
    required this.deletedOn,
    required this.nameFather,
    required this.mobileRelatesTo,
    required this.weight,
    required this.deliveryLocation,
    required this.deliveryLocationId,
    required this.updatedOn,
    required this.updatedBy,
    required this.mobileId,
    required this.sourceId,
    required this.childEid,
    required this.childEidt,
    required this.childAadharNo,
    required this.birthCertificateReceived,
    required this.entryType,
    required this.fullyImmunized,
    required this.receivedAllVaccines,
    required this.birthCertificateNo,
    required this.caseNo,
    required this.totalRecords,
    required this.qrCode,
    required this.totalPageSize,
    required this.pvtg,
    required this.hbigDate,
  });

  factory ChildRegistration.fromJson(Map<String, dynamic> json) =>
      _$ChildRegistrationFromJson(json);

  Map<String, dynamic> toJson() => _$ChildRegistrationToJson(this);
}
