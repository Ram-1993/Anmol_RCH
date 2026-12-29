// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mpnc_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MPNCResponsePojo _$MPNCResponsePojoFromJson(Map<String, dynamic> json) =>
    MPNCResponsePojo(
      message: json['message'] == null
          ? null
          : Message.fromJson(json['message'] as Map<String, dynamic>),
      result: json['result'] == null
          ? null
          : Result.fromJson(json['result'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MPNCResponsePojoToJson(MPNCResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      motherPnc: (json['mother_pnc'] as List<dynamic>?)
              ?.map((e) => MotherPnc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'mother_pnc': instance.motherPnc.map((e) => e.toJson()).toList(),
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String? ?? '',
      statusCode: json['status_code'] as String? ?? '',
      msg: json['msg'] as String? ?? '',
    );

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'msg': instance.msg,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      count: json['count'] as String? ?? '',
      totalRecords: json['total_records'] as String? ?? '',
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'count': instance.count,
      'total_records': instance.totalRecords,
    };

MotherPnc _$MotherPncFromJson(Map<String, dynamic> json) => MotherPnc(
      rowNumber: json['RowNumber'] == null ? 0 : safeInt(json['RowNumber']),
      sNo: json['SNo'] == null ? 0 : safeInt(json['SNo']),
      stateCode: json['State_Code'] == null ? 0 : safeInt(json['State_Code']),
      districtCode: json['District_Code'] == null
          ? ''
          : safeString(json['District_Code']),
      ruralUrban:
          json['Rural_Urban'] == null ? '' : safeString(json['Rural_Urban']),
      healthBlockCode: json['HealthBlock_Code'] == null
          ? ''
          : safeString(json['HealthBlock_Code']),
      talukaCode:
          json['Taluka_Code'] == null ? '' : safeString(json['Taluka_Code']),
      healthFacilityType: json['HealthFacility_Type'] == null
          ? ''
          : safeString(json['HealthFacility_Type']),
      healthFacilityCode: json['HealthFacility_Code'] == null
          ? ''
          : safeString(json['HealthFacility_Code']),
      healthSubFacilityCode: json['HealthSubFacility_Code'] == null
          ? ''
          : safeString(json['HealthSubFacility_Code']),
      villageCode:
          json['Village_Code'] == null ? '' : safeString(json['Village_Code']),
      financialYr:
          json['Financial_Yr'] == null ? '' : safeString(json['Financial_Yr']),
      financialYear: json['Financial_Year'] == null
          ? ''
          : safeString(json['Financial_Year']),
      registrationNo: json['Registration_no'] == null
          ? ''
          : safeString(json['Registration_no']),
      idNo: json['ID_No'] == null ? '' : safeString(json['ID_No']),
      pncNo: json['PNC_No'] == null ? '' : safeString(json['PNC_No']),
      pncType: json['PNC_Type'] == null ? '' : safeString(json['PNC_Type']),
      pncDate: json['PNC_Date'] == null ? '' : safeString(json['PNC_Date']),
      noOfIfaTabsGivenToMother: json['No_of_IFA_Tabs_given_to_mother'] == null
          ? ''
          : safeString(json['No_of_IFA_Tabs_given_to_mother']),
      dangerSignMother: json['DangerSign_Mother'] == null
          ? ''
          : safeString(json['DangerSign_Mother']),
      dangerSignMotherOther: json['DangerSign_Mother_Other'] == null
          ? ''
          : safeString(json['DangerSign_Mother_Other']),
      referralFacilityMother: json['ReferralFacility_Mother'] == null
          ? ''
          : safeString(json['ReferralFacility_Mother']),
      referralFacilityIdMother: json['ReferralFacilityID_Mother'] == null
          ? ''
          : safeString(json['ReferralFacilityID_Mother']),
      referralLoationOtherMother: json['ReferralLoationOther_Mother'] == null
          ? ''
          : safeString(json['ReferralLoationOther_Mother']),
      ppc: json['PPC'] == null ? '' : safeString(json['PPC']),
      otherPpcMethod: json['OtherPPC_Method'] == null
          ? ''
          : safeString(json['OtherPPC_Method']),
      motherDeath:
          json['Mother_Death'] == null ? false : safeBool(json['Mother_Death']),
      placeOfDeath: json['Place_of_death'] == null
          ? ''
          : safeString(json['Place_of_death']),
      motherDeathDate: json['Mother_Death_Date'] == null
          ? ''
          : safeString(json['Mother_Death_Date']),
      motherDeathReason: json['Mother_Death_Reason'] == null
          ? ''
          : safeString(json['Mother_Death_Reason']),
      motherDeathReasonOther: json['Mother_Death_Reason_Other'] == null
          ? ''
          : safeString(json['Mother_Death_Reason_Other']),
      remarks: json['Remarks'] == null ? '' : safeString(json['Remarks']),
      anmId: json['ANM_ID'] == null ? '' : safeString(json['ANM_ID']),
      ashaId: json['ASHA_ID'] == null ? '' : safeString(json['ASHA_ID']),
      caseNo: json['Case_no'] == null ? '' : safeString(json['Case_no']),
      createdOn:
          json['Created_On'] == null ? '' : safeString(json['Created_On']),
      mobileId: json['Mobile_ID'] == null ? '' : safeString(json['Mobile_ID']),
    );

Map<String, dynamic> _$MotherPncToJson(MotherPnc instance) => <String, dynamic>{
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
      'PNC_No': instance.pncNo,
      'PNC_Type': instance.pncType,
      'PNC_Date': instance.pncDate,
      'No_of_IFA_Tabs_given_to_mother': instance.noOfIfaTabsGivenToMother,
      'DangerSign_Mother': instance.dangerSignMother,
      'DangerSign_Mother_Other': instance.dangerSignMotherOther,
      'ReferralFacility_Mother': instance.referralFacilityMother,
      'ReferralFacilityID_Mother': instance.referralFacilityIdMother,
      'ReferralLoationOther_Mother': instance.referralLoationOtherMother,
      'PPC': instance.ppc,
      'OtherPPC_Method': instance.otherPpcMethod,
      'Mother_Death': instance.motherDeath,
      'Place_of_death': instance.placeOfDeath,
      'Mother_Death_Date': instance.motherDeathDate,
      'Mother_Death_Reason': instance.motherDeathReason,
      'Mother_Death_Reason_Other': instance.motherDeathReasonOther,
      'Remarks': instance.remarks,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'Created_On': instance.createdOn,
      'Mobile_ID': instance.mobileId,
    };
