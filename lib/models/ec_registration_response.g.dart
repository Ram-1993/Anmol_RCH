// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ec_registration_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EcRegistrationResponse _$EcRegistrationResponseFromJson(
        Map<String, dynamic> json) =>
    EcRegistrationResponse(
      message: Message.fromJson(json['message'] as Map<String, dynamic>),
      result: Result.fromJson(json['result'] as Map<String, dynamic>),
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EcRegistrationResponseToJson(
        EcRegistrationResponse instance) =>
    <String, dynamic>{
      'message': instance.message.toJson(),
      'result': instance.result.toJson(),
      'data': instance.data.toJson(),
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String,
      statusCode: json['status_code'] as String,
      msg: json['msg'] as String,
    );

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'msg': instance.msg,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      count: json['count'] as String,
      totalRecords: json['total_records'] as String,
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'count': instance.count,
      'total_records': instance.totalRecords,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      ecRegistration: (json['ec_registration'] as List<dynamic>)
          .map((e) => EcRegistrationData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'ec_registration':
          instance.ecRegistration.map((e) => e.toJson()).toList(),
    };

EcRegistrationData _$EcRegistrationDataFromJson(Map<String, dynamic> json) =>
    EcRegistrationData(
      rowNumber: (json['RowNumber'] as num?)?.toInt() ?? 0,
      sNo: (json['SNo'] as num?)?.toInt() ?? 0,
      stateCode: (json['State_Code'] as num?)?.toInt() ?? 0,
      districtCode: (json['District_Code'] as num?)?.toInt() ?? 0,
      ruralUrban: json['Rural_Urban'] as String? ?? '',
      healthBlockCode: (json['HealthBlock_Code'] as num?)?.toInt() ?? 0,
      talukaCode: json['Taluka_Code'] as String? ?? '',
      healthFacilityType: (json['HealthFacility_Type'] as num?)?.toInt() ?? 0,
      healthFacilityCode: (json['HealthFacility_Code'] as num?)?.toInt() ?? 0,
      healthSubFacilityCode:
          (json['HealthSubFacility_Code'] as num?)?.toInt() ?? 0,
      villageCode: (json['Village_Code'] as num?)?.toInt() ?? 0,
      financialYr: json['Financial_Yr'] as String? ?? '',
      financialYear: (json['Financial_Year'] as num?)?.toInt() ?? 0,
      registrationNo: (json['Registration_no'] as num?)?.toInt() ?? 0,
      idNo: json['ID_No'] as String? ?? '',
      registerSrno: (json['Register_srno'] as num?)?.toInt() ?? 0,
      nameWife: json['Name_wife'] as String? ?? '',
      nameHusband: json['Name_husband'] as String? ?? '',
      whoseMobile: json['Whose_mobile'] as String? ?? '',
      landlineNo: json['Landline_no'] as String? ?? '',
      mobileNo: json['Mobile_no'] as String? ?? '',
      dateRegis: json['Date_regis'] as String? ?? '',
      wifeCurrentAge: (json['Wife_current_age'] as num?)?.toInt() ?? 0,
      wifeMarryAge: (json['Wife_marry_age'] as num?)?.toInt() ?? 0,
      address: json['Address'] as String? ?? '',
      religionCode: (json['Religion_Code'] as num?)?.toInt() ?? 0,
      caste: (json['Caste'] as num?)?.toInt() ?? 0,
      identityType: json['Identity_type'] as String? ?? '',
      identityNumber: json['Identity_number'] as String? ?? '',
      maleChildBorn: (json['Male_child_born'] as num?)?.toInt() ?? 0,
      femaleChildBorn: (json['Female_child_born'] as num?)?.toInt() ?? 0,
      maleChildLive: (json['Male_child_live'] as num?)?.toInt() ?? 0,
      femaleChildLive: (json['Female_child_live'] as num?)?.toInt() ?? 0,
      youngChildGender: json['Young_child_gender'] as String? ?? '',
      youngChildAgeMonth: (json['Young_child_age_month'] as num?)?.toInt() ?? 0,
      youngChildAgeYear: (json['Young_child_age_year'] as num?)?.toInt() ?? 0,
      infertilityStatus: json['Infertility_status'] as String? ?? '',
      infertilityRefer: json['Infertility_refer'] as String? ?? '',
      pregnant: json['Pregnant'] as String? ?? '',
      pregnantTest: json['Pregnant_test'] as String? ?? '',
      eligible: json['Eligible'] as String? ?? '',
      status: json['Status'] as String? ?? '',
      anmId: (json['ANM_ID'] as num?)?.toInt() ?? 0,
      ashaId: (json['ASHA_ID'] as num?)?.toInt() ?? 0,
      caseNo: (json['Case_no'] as num?)?.toInt() ?? 0,
      flag: json['Flag'] as bool? ?? false,
      ipAddress: json['IP_address'] as String? ?? '',
      createdBy: (json['Created_By'] as num?)?.toInt() ?? 0,
      createdOn: json['Created_On'] as String? ?? '',
      aadharNo: (json['Aadhar_No'] as num?)?.toInt() ?? 0,
      eid: json['EID'] as String? ?? '',
      eidT: json['EIDT'] as String? ?? '',
      bplApl: (json['BPL_APL'] as num?)?.toInt() ?? 0,
      husbandAadhaarNo: (json['HusbandAadhaar_no'] as num?)?.toInt() ?? 0,
      pwAadhaarLinked: json['PW_AadhaarLinked'] as bool? ?? false,
      pwBankId: (json['PW_BankID'] as num?)?.toInt() ?? 0,
      pwAccNo: json['PW_AccNo'] as String? ?? '',
      pwIfscCode: json['PW_IFSCCode'] as String? ?? '',
      pwBranchName: json['PW_BranchName'] as String? ?? '',
      husbandAadhaarLinked: json['Husband_AadhaarLinked'] as bool? ?? false,
      husbandBankId: (json['Husband_BankID'] as num?)?.toInt() ?? 0,
      husbandAccNo: json['Husband_AccNo'] as String? ?? '',
      husbandIfscCode: json['Husband_IFSCCode'] as String? ?? '',
      husbandBranchName: json['Husband_BranchName'] as String? ?? '',
      inactiveECReason: json['InactiveECReason'] as String? ?? '',
      infertilityOptions: (json['InfertilityOptions'] as num?)?.toInt() ?? 0,
      infertilityReferDH: (json['InfertilityReferDH'] as num?)?.toInt() ?? 0,
      updatedOn: json['Updated_On'] as String? ?? '',
      updatedBy: (json['Updated_By'] as num?)?.toInt() ?? 0,
      deleteMother: (json['Delete_Mother'] as num?)?.toInt() ?? 0,
      reasonForDeletion: json['ReasonForDeletion'] as String? ?? '',
      deletedOn: json['DeletedOn'] as String? ?? '',
      cpsmsFlag: json['CPSMS_Flag'] as String? ?? '',
      isHusbandFather: json['IsHusbandFather'] as String? ?? '',
      mobileId: (json['Mobile_ID'] as num?)?.toInt() ?? 0,
      sourceId: (json['SourceID'] as num?)?.toInt() ?? 0,
      husbandEid: (json['Husband_EID'] as num?)?.toInt() ?? 0,
      husbandEidt: (json['Husband_EIDT'] as num?)?.toInt() ?? 0,
      reRegDone: (json['ReRegDone'] as num?)?.toInt() ?? 0,
      entryType: (json['Entry_Type'] as num?)?.toInt() ?? 0,
      birthDate: json['Birth_Date'] as String? ?? '',
      husCurrentAge: (json['Hus_current_age'] as num?)?.toInt() ?? 0,
      husMarryAge: (json['Hus_marry_age'] as num?)?.toInt() ?? 0,
      isPvtg: json['Is_PVTG'] as String? ?? '',
      totalRecords: (json['TotalRecords'] as num?)?.toInt() ?? 0,
      totalPageSize: (json['TotalPageSize'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$EcRegistrationDataToJson(EcRegistrationData instance) =>
    <String, dynamic>{
      'RowNumber': instance.rowNumber,
      'SNo': instance.sNo,
      'State_Code': instance.stateCode,
      'District_Code': instance.districtCode,
      'Rural_Urban': instance.ruralUrban,
      'HealthBlock_Code': instance.healthBlockCode,
      'Taluka_Code': instance.talukaCode,
      'HealthFacility_Type': instance.healthFacilityType,
      'HealthFacility_Code': instance.healthFacilityCode,
      'HealthSubFacility_Code': instance.healthSubFacilityCode,
      'Village_Code': instance.villageCode,
      'Financial_Yr': instance.financialYr,
      'Financial_Year': instance.financialYear,
      'Registration_no': instance.registrationNo,
      'ID_No': instance.idNo,
      'Register_srno': instance.registerSrno,
      'Name_wife': instance.nameWife,
      'Name_husband': instance.nameHusband,
      'Whose_mobile': instance.whoseMobile,
      'Landline_no': instance.landlineNo,
      'Mobile_no': instance.mobileNo,
      'Date_regis': instance.dateRegis,
      'Wife_current_age': instance.wifeCurrentAge,
      'Wife_marry_age': instance.wifeMarryAge,
      'Address': instance.address,
      'Religion_Code': instance.religionCode,
      'Caste': instance.caste,
      'Identity_type': instance.identityType,
      'Identity_number': instance.identityNumber,
      'Male_child_born': instance.maleChildBorn,
      'Female_child_born': instance.femaleChildBorn,
      'Male_child_live': instance.maleChildLive,
      'Female_child_live': instance.femaleChildLive,
      'Young_child_gender': instance.youngChildGender,
      'Young_child_age_month': instance.youngChildAgeMonth,
      'Young_child_age_year': instance.youngChildAgeYear,
      'Infertility_status': instance.infertilityStatus,
      'Infertility_refer': instance.infertilityRefer,
      'Pregnant': instance.pregnant,
      'Pregnant_test': instance.pregnantTest,
      'Eligible': instance.eligible,
      'Status': instance.status,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'Flag': instance.flag,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Aadhar_No': instance.aadharNo,
      'EID': instance.eid,
      'EIDT': instance.eidT,
      'BPL_APL': instance.bplApl,
      'HusbandAadhaar_no': instance.husbandAadhaarNo,
      'PW_AadhaarLinked': instance.pwAadhaarLinked,
      'PW_BankID': instance.pwBankId,
      'PW_AccNo': instance.pwAccNo,
      'PW_IFSCCode': instance.pwIfscCode,
      'PW_BranchName': instance.pwBranchName,
      'Husband_AadhaarLinked': instance.husbandAadhaarLinked,
      'Husband_BankID': instance.husbandBankId,
      'Husband_AccNo': instance.husbandAccNo,
      'Husband_IFSCCode': instance.husbandIfscCode,
      'Husband_BranchName': instance.husbandBranchName,
      'InactiveECReason': instance.inactiveECReason,
      'InfertilityOptions': instance.infertilityOptions,
      'InfertilityReferDH': instance.infertilityReferDH,
      'Updated_On': instance.updatedOn,
      'Updated_By': instance.updatedBy,
      'Delete_Mother': instance.deleteMother,
      'ReasonForDeletion': instance.reasonForDeletion,
      'DeletedOn': instance.deletedOn,
      'CPSMS_Flag': instance.cpsmsFlag,
      'IsHusbandFather': instance.isHusbandFather,
      'Mobile_ID': instance.mobileId,
      'SourceID': instance.sourceId,
      'Husband_EID': instance.husbandEid,
      'Husband_EIDT': instance.husbandEidt,
      'ReRegDone': instance.reRegDone,
      'Entry_Type': instance.entryType,
      'Birth_Date': instance.birthDate,
      'Hus_current_age': instance.husCurrentAge,
      'Hus_marry_age': instance.husMarryAge,
      'Is_PVTG': instance.isPvtg,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
    };
