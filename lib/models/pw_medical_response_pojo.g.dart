// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pw_medical_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwMedicalResponsePojo _$PwMedicalResponsePojoFromJson(
        Map<String, dynamic> json) =>
    PwMedicalResponsePojo(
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

Map<String, dynamic> _$PwMedicalResponsePojoToJson(
        PwMedicalResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String,
      statusCode: json['status_code'] as String? ?? '',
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
      motherMedical: (json['motherMedical'] as List<dynamic>?)
              ?.map((e) => MotherMedical.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'motherMedical': instance.motherMedical,
    };

MotherMedical _$MotherMedicalFromJson(Map<String, dynamic> json) =>
    MotherMedical(
      lmpDate: json['LMP_Date'] as String? ?? '',
      reg12Weeks: json['Reg_12Weeks'] as String? ?? '',
      eddDate: json['EDD_Date'] as String? ?? '',
      bloodGroup: json['Blood_Group'] as String? ?? '',
      pastIllness: json['Past_Illness'] as String? ?? '',
      otherPastIllness: json['OtherPast_Illness'] as String? ?? '',
      noOfPregnancy: json['No_Of_Pregnancy'] as String? ?? '',
      lastPregComplication: json['Last_Preg_Complication'] as String? ?? '',
      otherLastComplication: json['Other_Last_Complication'] as String? ?? '',
      outcomeLastPreg: json['Outcome_Last_Preg'] as String? ?? '',
      l2lPregComplication: json['L2L_Preg_Complication'] as String? ?? '',
      otherL2lComplication: json['Other_L2L_Complication'] as String? ?? '',
      outcomeL2lPreg: json['Outcome_L2L_Preg'] as String? ?? '',
      expectedDeliveryPlace: json['Expected_delivery_place'] as String? ?? '',
      placeName: json['Place_name'] as String? ?? '',
      vdrlTest: json['VDRL_Test'] as String? ?? '',
      vdrlDate: json['VDRL_Date'] as String? ?? '',
      vdrlResult: json['VDRL_Result'] as String? ?? '',
      hivTest: json['HIV_Test'] as String? ?? '',
      hivDate: json['HIV_Date'] as String? ?? '',
      anmId: json['ANM_ID'] as String? ?? '',
      ashaId: json['ASHA_ID'] as String? ?? '',
      ipAddress: json['IP_address'] as String? ?? '',
      lastPregComplicationLength:
          json['Last_Preg_Complication_Length'] as String? ?? '',
      l2lPregComplicationLength:
          json['L2L_Preg_Complication_Length'] as String? ?? '',
      pastIllnessLength: json['Past_Illness_Length'] as String? ?? '',
      hivResult: json['HIV_Result'] as String? ?? '',
      deliveryLocationId: json['DeliveryLocationID'] as String? ?? '',
      mobileId: json['Mobile_ID'] as String? ?? '',
      sourceId: json['SourceID'] as String? ?? '',
      bloodGroupTest: json['BloodGroup_Test'] as String? ?? '',
      reRegDone: json['ReRegDone'] as String? ?? '',
      hbsagTest: json['HBSAG_Test'] as String? ?? '',
      hbsagDate: json['HBSAG_Date'] as String? ?? '',
      hbsagResult: json['HBSAG_Result'] as String? ?? '',
      rowNumber: json['RowNumber'] as String? ?? '',
      sNo: json['SNo'] as String? ?? '',
      caseNo: json['Case_no'] as String? ?? '',
      createdBy: json['Created_By'] as String? ?? '',
      createdOn: json['Created_On'] as String? ?? '',
      updatedOn: json['Updated_On'] as String? ?? '',
      updatedBy: json['Updated_By'] as String? ?? '',
      totalRecords: json['TotalRecords'] as String? ?? '',
      totalPageSize: json['TotalPageSize'] as String? ?? '',
      stateCode: json['state_code'] as String? ?? '',
      districtCode: json['District_Code'] as String? ?? '',
      ruralUrban: json['Rural_Urban'] as String? ?? '',
      healthBlockCode: json['HealthBlock_Code'] as String? ?? '',
      talukaCode: json['Taluka_Code'] as String? ?? '',
      healthFacilityType: json['HealthFacility_Type'] as String? ?? '',
      healthFacilityCode: json['HealthFacility_Code'] as String? ?? '',
      healthSubFacilityCode: json['HealthSubFacility_Code'] as String? ?? '',
      villageCode: json['Village_Code'] as String? ?? '',
      financialYr: json['Financial_Yr'] as String? ?? '',
      financialYear: json['Financial_Year'] as String? ?? '',
      registrationNo: json['Registration_no'] as String? ?? '',
      idNo: json['ID_No'] as String? ?? '',
    );

Map<String, dynamic> _$MotherMedicalToJson(MotherMedical instance) =>
    <String, dynamic>{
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
      'LMP_Date': instance.lmpDate,
      'Reg_12Weeks': instance.reg12Weeks,
      'EDD_Date': instance.eddDate,
      'Blood_Group': instance.bloodGroup,
      'Past_Illness': instance.pastIllness,
      'OtherPast_Illness': instance.otherPastIllness,
      'No_Of_Pregnancy': instance.noOfPregnancy,
      'Last_Preg_Complication': instance.lastPregComplication,
      'Other_Last_Complication': instance.otherLastComplication,
      'Outcome_Last_Preg': instance.outcomeLastPreg,
      'L2L_Preg_Complication': instance.l2lPregComplication,
      'Other_L2L_Complication': instance.otherL2lComplication,
      'Outcome_L2L_Preg': instance.outcomeL2lPreg,
      'Expected_delivery_place': instance.expectedDeliveryPlace,
      'Place_name': instance.placeName,
      'VDRL_Test': instance.vdrlTest,
      'VDRL_Date': instance.vdrlDate,
      'VDRL_Result': instance.vdrlResult,
      'HIV_Test': instance.hivTest,
      'HIV_Date': instance.hivDate,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Last_Preg_Complication_Length': instance.lastPregComplicationLength,
      'L2L_Preg_Complication_Length': instance.l2lPregComplicationLength,
      'Past_Illness_Length': instance.pastIllnessLength,
      'HIV_Result': instance.hivResult,
      'DeliveryLocationID': instance.deliveryLocationId,
      'Mobile_ID': instance.mobileId,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'SourceID': instance.sourceId,
      'BloodGroup_Test': instance.bloodGroupTest,
      'ReRegDone': instance.reRegDone,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
      'HBSAG_Test': instance.hbsagTest,
      'HBSAG_Date': instance.hbsagDate,
      'HBSAG_Result': instance.hbsagResult,
    };
