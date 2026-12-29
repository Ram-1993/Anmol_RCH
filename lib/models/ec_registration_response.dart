import 'package:json_annotation/json_annotation.dart';

part 'ec_registration_response.g.dart';

@JsonSerializable(explicitToJson: true)
class EcRegistrationResponse {
  final Message message;
  final Result result;
  final Data data;

  EcRegistrationResponse({
    required this.message,
    required this.result,
    required this.data,
  });

  factory EcRegistrationResponse.fromJson(Map<String, dynamic> json) =>
      _$EcRegistrationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EcRegistrationResponseToJson(this);
}

@JsonSerializable()
class Message {
  final String status;
  @JsonKey(name: 'status_code')
  final String statusCode;
  final String msg;

  Message({required this.status, required this.statusCode, required this.msg});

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

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: 'ec_registration')
  final List<EcRegistrationData> ecRegistration;

  Data({required this.ecRegistration});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class EcRegistrationData {
  @JsonKey(name: 'RowNumber', defaultValue: 0)
  final int rowNumber;

  @JsonKey(name: 'SNo', defaultValue: 0)
  final int sNo;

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
  final String idNo;

  @JsonKey(name: 'Register_srno', defaultValue: 0)
  final int registerSrno;

  @JsonKey(name: 'Name_wife', defaultValue: "")
  final String nameWife;

  @JsonKey(name: 'Name_husband', defaultValue: "")
  final String nameHusband;

  @JsonKey(name: 'Whose_mobile', defaultValue: "")
  final String whoseMobile;

  @JsonKey(name: 'Landline_no', defaultValue: "")
  final String landlineNo;

  @JsonKey(name: 'Mobile_no', defaultValue: "")
  final String mobileNo;

  @JsonKey(name: 'Date_regis', defaultValue: "")
  final String dateRegis;

  @JsonKey(name: 'Wife_current_age', defaultValue: 0)
  final int wifeCurrentAge;

  @JsonKey(name: 'Wife_marry_age', defaultValue: 0)
  final int wifeMarryAge;

  @JsonKey(name: 'Address', defaultValue: "")
  final String address;

  @JsonKey(name: 'Religion_Code', defaultValue: 0)
  final int religionCode;

  @JsonKey(name: 'Caste', defaultValue: 0)
  final int caste;

  @JsonKey(name: 'Identity_type', defaultValue: "")
  final String identityType;

  @JsonKey(name: 'Identity_number', defaultValue: "")
  final String identityNumber;

  @JsonKey(name: 'Male_child_born', defaultValue: 0)
  final int maleChildBorn;

  @JsonKey(name: 'Female_child_born', defaultValue: 0)
  final int femaleChildBorn;

  @JsonKey(name: 'Male_child_live', defaultValue: 0)
  final int maleChildLive;

  @JsonKey(name: 'Female_child_live', defaultValue: 0)
  final int femaleChildLive;

  @JsonKey(name: 'Young_child_gender', defaultValue: "")
  final String youngChildGender;

  @JsonKey(name: 'Young_child_age_month', defaultValue: 0)
  final int youngChildAgeMonth;

  @JsonKey(name: 'Young_child_age_year', defaultValue: 0)
  final int youngChildAgeYear;

  @JsonKey(name: 'Infertility_status', defaultValue: "")
  final String infertilityStatus;

  @JsonKey(name: 'Infertility_refer', defaultValue: "")
  final String infertilityRefer;

  @JsonKey(name: 'Pregnant', defaultValue: "")
  final String pregnant;

  @JsonKey(name: 'Pregnant_test', defaultValue: "")
  final String pregnantTest;

  @JsonKey(name: 'Eligible', defaultValue: "")
  final String eligible;

  @JsonKey(name: 'Status', defaultValue: "")
  final String status;

  @JsonKey(name: 'ANM_ID', defaultValue: 0)
  final int anmId;

  @JsonKey(name: 'ASHA_ID', defaultValue: 0)
  final int ashaId;

  @JsonKey(name: 'Case_no', defaultValue: 0)
  final int caseNo;

  @JsonKey(name: 'Flag', defaultValue: false)
  final bool flag;

  @JsonKey(name: 'IP_address', defaultValue: "")
  final String ipAddress;

  @JsonKey(name: 'Created_By', defaultValue: 0)
  final int createdBy;

  @JsonKey(name: 'Created_On', defaultValue: "")
  final String createdOn;

  @JsonKey(name: 'Aadhar_No', defaultValue: 0)
  final int aadharNo;

  @JsonKey(name: 'EID', defaultValue: "")
  final String eid;

  @JsonKey(name: 'EIDT', defaultValue: "")
  final String eidT;

  @JsonKey(name: 'BPL_APL', defaultValue: 0)
  final int bplApl;

  @JsonKey(name: 'HusbandAadhaar_no', defaultValue: 0)
  final int husbandAadhaarNo;

  @JsonKey(name: 'PW_AadhaarLinked', defaultValue: false)
  final bool pwAadhaarLinked;

  @JsonKey(name: 'PW_BankID', defaultValue: 0)
  final int pwBankId;

  @JsonKey(name: 'PW_AccNo', defaultValue: "")
  final String pwAccNo;

  @JsonKey(name: 'PW_IFSCCode', defaultValue: "")
  final String pwIfscCode;

  @JsonKey(name: 'PW_BranchName', defaultValue: "")
  final String pwBranchName;

  @JsonKey(name: 'Husband_AadhaarLinked', defaultValue: false)
  final bool husbandAadhaarLinked;

  @JsonKey(name: 'Husband_BankID', defaultValue: 0)
  final int husbandBankId;

  @JsonKey(name: 'Husband_AccNo', defaultValue: "")
  final String husbandAccNo;

  @JsonKey(name: 'Husband_IFSCCode', defaultValue: "")
  final String husbandIfscCode;

  @JsonKey(name: 'Husband_BranchName', defaultValue: "")
  final String husbandBranchName;

  @JsonKey(name: 'InactiveECReason', defaultValue: "")
  final String inactiveECReason;

  @JsonKey(name: 'InfertilityOptions', defaultValue: 0)
  final int infertilityOptions;

  @JsonKey(name: 'InfertilityReferDH', defaultValue: 0)
  final int infertilityReferDH;

  @JsonKey(name: 'Updated_On', defaultValue: "")
  final String updatedOn;

  @JsonKey(name: 'Updated_By', defaultValue: 0)
  final int updatedBy;

  @JsonKey(name: 'Delete_Mother', defaultValue: 0)
  final int deleteMother;

  @JsonKey(name: 'ReasonForDeletion', defaultValue: "")
  final String reasonForDeletion;

  @JsonKey(name: 'DeletedOn', defaultValue: "")
  final String deletedOn;

  @JsonKey(name: 'CPSMS_Flag', defaultValue: "")
  final String cpsmsFlag;

  @JsonKey(name: 'IsHusbandFather', defaultValue: "")
  final String isHusbandFather;

  @JsonKey(name: 'Mobile_ID', defaultValue: 0)
  final int mobileId;

  @JsonKey(name: 'SourceID', defaultValue: 0)
  final int sourceId;

  @JsonKey(name: 'Husband_EID', defaultValue: 0)
  final int husbandEid;

  @JsonKey(name: 'Husband_EIDT', defaultValue: 0)
  final int husbandEidt;

  @JsonKey(name: 'ReRegDone', defaultValue: 0)
  final int reRegDone;

  @JsonKey(name: 'Entry_Type', defaultValue: 0)
  final int entryType;

  @JsonKey(name: 'Birth_Date', defaultValue: "")
  final String birthDate;

  @JsonKey(name: 'Hus_current_age', defaultValue: 0)
  final int husCurrentAge;

  @JsonKey(name: 'Hus_marry_age', defaultValue: 0)
  final int husMarryAge;

  @JsonKey(name: 'Is_PVTG', defaultValue: "")
  final String isPvtg;

  @JsonKey(name: 'TotalRecords', defaultValue: 0)
  final int totalRecords;

  @JsonKey(name: 'TotalPageSize', defaultValue: 0)
  final int totalPageSize;

  EcRegistrationData({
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
    required this.registerSrno,
    required this.nameWife,
    required this.nameHusband,
    required this.whoseMobile,
    required this.landlineNo,
    required this.mobileNo,
    required this.dateRegis,
    required this.wifeCurrentAge,
    required this.wifeMarryAge,
    required this.address,
    required this.religionCode,
    required this.caste,
    required this.identityType,
    required this.identityNumber,
    required this.maleChildBorn,
    required this.femaleChildBorn,
    required this.maleChildLive,
    required this.femaleChildLive,
    required this.youngChildGender,
    required this.youngChildAgeMonth,
    required this.youngChildAgeYear,
    required this.infertilityStatus,
    required this.infertilityRefer,
    required this.pregnant,
    required this.pregnantTest,
    required this.eligible,
    required this.status,
    required this.anmId,
    required this.ashaId,
    required this.caseNo,
    required this.flag,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.aadharNo,
    required this.eid,
    required this.eidT,
    required this.bplApl,
    required this.husbandAadhaarNo,
    required this.pwAadhaarLinked,
    required this.pwBankId,
    required this.pwAccNo,
    required this.pwIfscCode,
    required this.pwBranchName,
    required this.husbandAadhaarLinked,
    required this.husbandBankId,
    required this.husbandAccNo,
    required this.husbandIfscCode,
    required this.husbandBranchName,
    required this.inactiveECReason,
    required this.infertilityOptions,
    required this.infertilityReferDH,
    required this.updatedOn,
    required this.updatedBy,
    required this.deleteMother,
    required this.reasonForDeletion,
    required this.deletedOn,
    required this.cpsmsFlag,
    required this.isHusbandFather,
    required this.mobileId,
    required this.sourceId,
    required this.husbandEid,
    required this.husbandEidt,
    required this.reRegDone,
    required this.entryType,
    required this.birthDate,
    required this.husCurrentAge,
    required this.husMarryAge,
    required this.isPvtg,
    required this.totalRecords,
    required this.totalPageSize,
  });


  factory EcRegistrationData.fromJson(Map<String, dynamic> json) =>
      _$EcRegistrationDataFromJson(json);

  Map<String, dynamic> toJson() => _$EcRegistrationDataToJson(this);
  @override
  String toString() {
    return 'EcRegistration{rowNumber: $rowNumber, sNo: $sNo, stateCode: $stateCode, districtCode: $districtCode, ruralUrban: $ruralUrban, healthBlockCode: $healthBlockCode, talukaCode: $talukaCode, healthFacilityType: $healthFacilityType, healthFacilityCode: $healthFacilityCode, healthSubFacilityCode: $healthSubFacilityCode, villageCode: $villageCode, financialYr: $financialYr, financialYear: $financialYear, registrationNo: $registrationNo, idNo: $idNo, registerSrno: $registerSrno, nameWife: $nameWife, nameHusband: $nameHusband, whoseMobile: $whoseMobile, landlineNo: $landlineNo, mobileNo: $mobileNo, dateRegis: $dateRegis, wifeCurrentAge: $wifeCurrentAge, wifeMarryAge: $wifeMarryAge, address: $address, religionCode: $religionCode, caste: $caste, identityType: $identityType, identityNumber: $identityNumber, maleChildBorn: $maleChildBorn, femaleChildBorn: $femaleChildBorn, maleChildLive: $maleChildLive, femaleChildLive: $femaleChildLive, youngChildGender: $youngChildGender, youngChildAgeMonth: $youngChildAgeMonth, youngChildAgeYear: $youngChildAgeYear, infertilityStatus: $infertilityStatus, infertilityRefer: $infertilityRefer, pregnant: $pregnant, pregnantTest: $pregnantTest, eligible: $eligible, status: $status, anmId: $anmId, ashaId: $ashaId, caseNo: $caseNo, flag: $flag, ipAddress: $ipAddress, createdBy: $createdBy, createdOn: $createdOn, aadharNo: $aadharNo, eid: $eid, eidT: $eidT, bplApl: $bplApl, husbandAadhaarNo: $husbandAadhaarNo, pwAadhaarLinked: $pwAadhaarLinked, pwBankId: $pwBankId, pwAccNo: $pwAccNo, pwIfscCode: $pwIfscCode, pwBranchName: $pwBranchName, husbandAadhaarLinked: $husbandAadhaarLinked, husbandBankId: $husbandBankId, husbandAccNo: $husbandAccNo, husbandIfscCode: $husbandIfscCode, husbandBranchName: $husbandBranchName, inactiveECReason: $inactiveECReason, infertilityOptions: $infertilityOptions, infertilityReferDH: $infertilityReferDH, updatedOn: $updatedOn, updatedBy: $updatedBy, deleteMother: $deleteMother, reasonForDeletion: $reasonForDeletion, deletedOn: $deletedOn, cpsmsFlag: $cpsmsFlag, isHusbandFather: $isHusbandFather, mobileId: $mobileId, sourceId: $sourceId, husbandEid: $husbandEid, husbandEidt: $husbandEidt, reRegDone: $reRegDone, entryType: $entryType, birthDate: $birthDate, husCurrentAge: $husCurrentAge, husMarryAge: $husMarryAge, isPvtg: $isPvtg, totalRecords: $totalRecords, totalPageSize: $totalPageSize}';
  }
}
