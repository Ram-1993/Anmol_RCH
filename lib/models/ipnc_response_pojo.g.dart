// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ipnc_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IPNCResponsePojo _$IPNCResponsePojoFromJson(Map<String, dynamic> json) =>
    IPNCResponsePojo(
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

Map<String, dynamic> _$IPNCResponsePojoToJson(IPNCResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      infantPnc: (json['infant_pnc'] as List<dynamic>?)
              ?.map((e) => InfantPnc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'infant_pnc': instance.infantPnc.map((e) => e.toJson()).toList(),
    };

InfantPnc _$InfantPncFromJson(Map<String, dynamic> json) => InfantPnc(
      rowNumber: json['RowNumber'] == null ? '' : safeString(json['RowNumber']),
      sNo: json['SNo'] == null ? '' : safeString(json['SNo']),
      stateCode:
          json['state_code'] == null ? '' : safeString(json['state_code']),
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
      infantRegistration: json['InfantRegistration'] == null
          ? ''
          : safeString(json['InfantRegistration']),
      pncNo: json['PNC_No'] == null ? '' : safeString(json['PNC_No']),
      pncType: json['PNC_Type'] == null ? '' : safeString(json['PNC_Type']),
      pncDate: json['PNC_Date'] == null ? '' : safeString(json['PNC_Date']),
      infantWeight: json['Infant_Weight'] == null
          ? ''
          : safeString(json['Infant_Weight']),
      dangerSignInfant: json['DangerSign_Infant'] == null
          ? ''
          : safeString(json['DangerSign_Infant']),
      dangerSignInfantOther: json['DangerSign_Infant_Other'] == null
          ? ''
          : safeString(json['DangerSign_Infant_Other']),
      dangerSignInfantLength: json['DangerSign_Infant_length'] == null
          ? 0
          : safeInt(json['DangerSign_Infant_length']),
      referralFacilityInfant: json['ReferralFacility_Infant'] == null
          ? ''
          : safeString(json['ReferralFacility_Infant']),
      referralFacilityIDInfant: json['ReferralFacilityID_Infant'] == null
          ? ''
          : safeString(json['ReferralFacilityID_Infant']),
      referralLocationOtherInfant: json['ReferralLoationOther_Infant'] == null
          ? ''
          : safeString(json['ReferralLoationOther_Infant']),
      infantDeath:
          json['Infant_Death'] == null ? '' : safeString(json['Infant_Death']),
      placeOfDeath: json['Place_of_death'] == null
          ? ''
          : safeString(json['Place_of_death']),
      infantDeathDate: json['Infant_Death_Date'] == null
          ? ''
          : safeString(json['Infant_Death_Date']),
      infantDeathReason: json['Infant_Death_Reason'] == null
          ? ''
          : safeString(json['Infant_Death_Reason']),
      infantDeathReasonOther: json['Infant_Death_Reason_Other'] == null
          ? ''
          : safeString(json['Infant_Death_Reason_Other']),
      infantDeathReasonLength: json['Infant_Death_Reason_length'] == null
          ? 0
          : safeInt(json['Infant_Death_Reason_length']),
      remarks: json['Remarks'] == null ? '' : safeString(json['Remarks']),
      anmId: json['ANM_ID'] == null ? '' : safeString(json['ANM_ID']),
      ashaId: json['ASHA_ID'] == null ? '' : safeString(json['ASHA_ID']),
      caseNo: json['Case_no'] == null ? '' : safeString(json['Case_no']),
      ipAddress:
          json['IP_address'] == null ? '' : safeString(json['IP_address']),
      createdBy:
          json['Created_By'] == null ? '' : safeString(json['Created_By']),
      createdOn:
          json['Created_On'] == null ? '' : safeString(json['Created_On']),
      mobileId: json['Mobile_ID'] == null ? '' : safeString(json['Mobile_ID']),
      updatedBy:
          json['Updated_By'] == null ? '' : safeString(json['Updated_By']),
      updatedOn:
          json['Updated_On'] == null ? '' : safeString(json['Updated_On']),
      sourceId: json['SourceID'] == null ? '' : safeString(json['SourceID']),
      totalRecords:
          json['TotalRecords'] == null ? 0 : safeInt(json['TotalRecords']),
      totalPageSize:
          json['TotalPageSize'] == null ? 0 : safeInt(json['TotalPageSize']),
    );

Map<String, dynamic> _$InfantPncToJson(InfantPnc instance) => <String, dynamic>{
      'RowNumber': instance.rowNumber,
      'SNo': instance.sNo,
      'state_code': instance.stateCode,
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
      'InfantRegistration': instance.infantRegistration,
      'PNC_No': instance.pncNo,
      'PNC_Type': instance.pncType,
      'PNC_Date': instance.pncDate,
      'Infant_Weight': instance.infantWeight,
      'DangerSign_Infant': instance.dangerSignInfant,
      'DangerSign_Infant_Other': instance.dangerSignInfantOther,
      'DangerSign_Infant_length': instance.dangerSignInfantLength,
      'ReferralFacility_Infant': instance.referralFacilityInfant,
      'ReferralFacilityID_Infant': instance.referralFacilityIDInfant,
      'ReferralLoationOther_Infant': instance.referralLocationOtherInfant,
      'Infant_Death': instance.infantDeath,
      'Place_of_death': instance.placeOfDeath,
      'Infant_Death_Date': instance.infantDeathDate,
      'Infant_Death_Reason': instance.infantDeathReason,
      'Infant_Death_Reason_Other': instance.infantDeathReasonOther,
      'Infant_Death_Reason_length': instance.infantDeathReasonLength,
      'Remarks': instance.remarks,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Mobile_ID': instance.mobileId,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'SourceID': instance.sourceId,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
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
