// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'anc_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AncResponsePojo _$AncResponsePojoFromJson(Map<String, dynamic> json) =>
    AncResponsePojo(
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

Map<String, dynamic> _$AncResponsePojoToJson(AncResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      motherAnc: (json['mother_anc'] as List<dynamic>?)
              ?.map((e) => MotherAnc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'mother_anc': instance.motherAnc,
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String? ?? '',
      statusCode: json['State_Code'] as String? ?? '',
      msg: json['msg'] as String? ?? '',
    );

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
      'status': instance.status,
      'State_Code': instance.statusCode,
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

MotherAnc _$MotherAncFromJson(Map<String, dynamic> json) => MotherAnc(
      rowNumber: json['RowNumber'] == null ? 0 : safeInt(json['RowNumber']),
      sNo: json['SNo'] == null ? 0 : safeInt(json['SNo']),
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
      ancNo: json['ANC_No'] == null ? '' : safeString(json['ANC_No']),
      ancType: json['ANC_Type'] == null ? '' : safeString(json['ANC_Type']),
      ancDate: json['ANC_Date'] == null ? '' : safeString(json['ANC_Date']),
      pregnancyMonth: json['Pregnancy_Month'] == null
          ? ''
          : safeString(json['Pregnancy_Month']),
      abortionIfAny: json['Abortion_IfAny'] == null
          ? false
          : safeBool(json['Abortion_IfAny']),
      abortionType: json['Abortion_Type'] == null
          ? ''
          : safeString(json['Abortion_Type']),
      abortionPregWeeks: json['Abortion_Preg_Weeks'] == null
          ? ''
          : safeString(json['Abortion_Preg_Weeks']),
      inducedIndicateFacility: json['Induced_Indicate_Facility'] == null
          ? ''
          : safeString(json['Induced_Indicate_Facility']),
      weight: json['Weight'] == null ? '' : safeString(json['Weight']),
      bpSystolic:
          json['BP_Systolic'] == null ? '' : safeString(json['BP_Systolic']),
      bpDiastolic:
          json['BP_Distolic'] == null ? '' : safeString(json['BP_Distolic']),
      odemaFeet:
          json['Odema_Feet'] == null ? '' : safeString(json['Odema_Feet']),
      hbGm: json['Hb_gm'] == null ? '' : safeString(json['Hb_gm']),
      urineAlbumin: json['Urine_Albumin'] == null
          ? ''
          : safeString(json['Urine_Albumin']),
      urineSugar:
          json['Urine_Sugar'] == null ? '' : safeString(json['Urine_Sugar']),
      bloodSugarFasting: json['Blood_Sugar_Fasting'] == null
          ? ''
          : safeString(json['Blood_Sugar_Fasting']),
      bloodSugarPostPrandial: json['Blood_Sugar_Post_Prandial'] == null
          ? ''
          : safeString(json['Blood_Sugar_Post_Prandial']),
      tt1Date: json['TT1_Date'] == null ? '' : safeString(json['TT1_Date']),
      tt2Date: json['TT2_Date'] == null ? '' : safeString(json['TT2_Date']),
      ttbDate: json['TTB_Date'] == null ? '' : safeString(json['TTB_Date']),
      faGiven: json['FA_Given'] == null ? '' : safeString(json['FA_Given']),
      ifaGiven: json['IFA_Given'] == null ? '' : safeString(json['IFA_Given']),
      abdomanFh:
          json['Abdoman_FH'] == null ? '' : safeString(json['Abdoman_FH']),
      abdomanFhs:
          json['Abdoman_FHS'] == null ? '' : safeString(json['Abdoman_FHS']),
      abdomanFp:
          json['Abdoman_FP'] == null ? '' : safeString(json['Abdoman_FP']),
      foetalMovements: json['Foetal_Movements'] == null
          ? ''
          : safeString(json['Foetal_Movements']),
      symptomsHighRisk: json['Symptoms_High_Risk'] == null
          ? ''
          : safeString(json['Symptoms_High_Risk']),
      referralDate: json['Referral_Date'] == null
          ? ''
          : safeString(json['Referral_Date']),
      referralFacility: json['Referral_facility'] == null
          ? ''
          : safeString(json['Referral_facility']),
      referralLocation: json['Referral_location'] == null
          ? ''
          : safeString(json['Referral_location']),
      maternalDeath: json['Maternal_Death'] == null
          ? false
          : safeBool(json['Maternal_Death']),
      deathDate:
          json['Death_Date'] == null ? '' : safeString(json['Death_Date']),
      deathReason:
          json['Death_Reason'] == null ? '' : safeString(json['Death_Reason']),
      anmId: json['ANM_ID'] == null ? '' : safeString(json['ANM_ID']),
      ashaId: json['ASHA_ID'] == null ? '' : safeString(json['ASHA_ID']),
      caseNo: json['Case_no'] == null ? '' : safeString(json['Case_no']),
      ipAddress:
          json['IP_address'] == null ? '' : safeString(json['IP_address']),
      createdBy:
          json['Created_By'] == null ? '' : safeString(json['Created_By']),
      createdOn:
          json['Created_On'] == null ? '' : safeString(json['Created_On']),
      abortionDate: json['Abortion_date'] == null
          ? ''
          : safeString(json['Abortion_date']),
      urineTest:
          json['Urine_Test'] == null ? '' : safeString(json['Urine_Test']),
      bloodSugarTest: json['BloodSugar_Test'] == null
          ? ''
          : safeString(json['BloodSugar_Test']),
      ttDate: json['TT_Date'] == null ? '' : safeString(json['TT_Date']),
      ttCode: json['TT_Code'] == null ? '' : safeString(json['TT_Code']),
      ppmc: json['PPMC'] == null ? '' : safeString(json['PPMC']),
      other: json['Other'] == null ? '' : safeString(json['Other']),
      symptomsHighRiskLength: json['Symptoms_High_Risk_Length'] == null
          ? ''
          : safeString(json['Symptoms_High_Risk_Length']),
      deathReasonLength: json['Death_Reason_Length'] == null
          ? ''
          : safeString(json['Death_Reason_Length']),
      otherSymptomsHighRisk: json['Other_Symptoms_High_Risk'] == null
          ? ''
          : safeString(json['Other_Symptoms_High_Risk']),
      deliveryLocationId: json['DeliveryLocationID'] == null
          ? ''
          : safeString(json['DeliveryLocationID']),
      facilityPlaceAncDone: json['FacilityPlaceANCDone'] == null
          ? ''
          : safeString(json['FacilityPlaceANCDone']),
      facilityLocationIdAncDone: json['FacilityLocationIDANCDone'] == null
          ? ''
          : safeString(json['FacilityLocationIDANCDone']),
      facilityLocationAncDone: json['FacilityLocationANCDone'] == null
          ? ''
          : safeString(json['FacilityLocationANCDone']),
      mobileId: json['Mobile_ID'] == null ? '' : safeString(json['Mobile_ID']),
      updatedBy:
          json['Updated_By'] == null ? '' : safeString(json['Updated_By']),
      updatedOn:
          json['Updated_On'] == null ? '' : safeString(json['Updated_On']),
      sourceId: json['SourceID'] == null ? '' : safeString(json['SourceID']),
      reRegDone: json['ReRegDone'] == null ? '' : safeString(json['ReRegDone']),
      totalRecords:
          json['TotalRecords'] == null ? '' : safeString(json['TotalRecords']),
      totalPageSize: json['TotalPageSize'] == null
          ? ''
          : safeString(json['TotalPageSize']),
    );

Map<String, dynamic> _$MotherAncToJson(MotherAnc instance) => <String, dynamic>{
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
      'ANC_No': instance.ancNo,
      'ANC_Type': instance.ancType,
      'ANC_Date': instance.ancDate,
      'Pregnancy_Month': instance.pregnancyMonth,
      'Abortion_IfAny': instance.abortionIfAny,
      'Abortion_Type': instance.abortionType,
      'Abortion_Preg_Weeks': instance.abortionPregWeeks,
      'Induced_Indicate_Facility': instance.inducedIndicateFacility,
      'Weight': instance.weight,
      'BP_Systolic': instance.bpSystolic,
      'BP_Distolic': instance.bpDiastolic,
      'Odema_Feet': instance.odemaFeet,
      'Hb_gm': instance.hbGm,
      'Urine_Albumin': instance.urineAlbumin,
      'Urine_Sugar': instance.urineSugar,
      'Blood_Sugar_Fasting': instance.bloodSugarFasting,
      'Blood_Sugar_Post_Prandial': instance.bloodSugarPostPrandial,
      'TT1_Date': instance.tt1Date,
      'TT2_Date': instance.tt2Date,
      'TTB_Date': instance.ttbDate,
      'FA_Given': instance.faGiven,
      'IFA_Given': instance.ifaGiven,
      'Abdoman_FH': instance.abdomanFh,
      'Abdoman_FHS': instance.abdomanFhs,
      'Abdoman_FP': instance.abdomanFp,
      'Foetal_Movements': instance.foetalMovements,
      'Symptoms_High_Risk': instance.symptomsHighRisk,
      'Referral_Date': instance.referralDate,
      'Referral_facility': instance.referralFacility,
      'Referral_location': instance.referralLocation,
      'Maternal_Death': instance.maternalDeath,
      'Death_Date': instance.deathDate,
      'Death_Reason': instance.deathReason,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Abortion_date': instance.abortionDate,
      'Urine_Test': instance.urineTest,
      'BloodSugar_Test': instance.bloodSugarTest,
      'TT_Date': instance.ttDate,
      'TT_Code': instance.ttCode,
      'PPMC': instance.ppmc,
      'Other': instance.other,
      'Symptoms_High_Risk_Length': instance.symptomsHighRiskLength,
      'Death_Reason_Length': instance.deathReasonLength,
      'Other_Symptoms_High_Risk': instance.otherSymptomsHighRisk,
      'DeliveryLocationID': instance.deliveryLocationId,
      'FacilityPlaceANCDone': instance.facilityPlaceAncDone,
      'FacilityLocationIDANCDone': instance.facilityLocationIdAncDone,
      'FacilityLocationANCDone': instance.facilityLocationAncDone,
      'Mobile_ID': instance.mobileId,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'SourceID': instance.sourceId,
      'ReRegDone': instance.reRegDone,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
    };
