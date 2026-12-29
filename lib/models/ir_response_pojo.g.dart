// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ir_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IRResponsePojo _$IRResponsePojoFromJson(Map<String, dynamic> json) =>
    IRResponsePojo(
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

Map<String, dynamic> _$IRResponsePojoToJson(IRResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      motherInfant: (json['motherInfant'] as List<dynamic>?)
              ?.map((e) => MotherInfant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'motherInfant': instance.motherInfant.map((e) => e.toJson()).toList(),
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
      totalRecords: json['total_records'] as String? ?? '',
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'count': instance.count,
      'total_records': instance.totalRecords,
    };

MotherInfant _$MotherInfantFromJson(Map<String, dynamic> json) => MotherInfant(
      infantNo: json['Infant_No'] as String? ?? '',
      infantName: json['Infant_Name'] as String? ?? '',
      infantTerm: json['Infant_Term'] as String? ?? '',
      babyCriedImmediatelyAtBirth:
          json['Baby_Cried_Immediately_At_Birth'] as String? ?? '',
      reSucitationDone: json['Resucitation_Done'] as String? ?? '',
      anyDefectSeenAtBirth: json['Any_Defect_Seen_At_Birth'] as String? ?? '',
      genderInfant: json['Gender_Infant'] as String? ?? '',
      weight: json['Weight'] as String? ?? '',
      breastFeeding: json['Breast_Feeding'] as String? ?? '',
      oPVDate: json['OPV_Date'] as String? ?? '',
      bCGDate: json['BCG_Date'] as String? ?? '',
      hEPBDate: json['HEP_B_Date'] as String? ?? '',
      vitKDate: json['Vit_K_Date'] as String? ?? '',
      aNMId: json['ANM_ID'] as String? ?? '',
      aSHAId: json['ASHA_ID'] as String? ?? '',
      caseNo: json['Case_no'] as String? ?? '',
      iPAddress: json['IP_address'] as String? ?? '',
      createdBy: json['Created_By'] as String? ?? '',
      createdOn: json['Created_On'] as String? ?? '',
      injCorticosteriodsGiven:
          json['Inj_Corticosteriods_Given'] as String? ?? '',
      higherFacility: json['Higher_Facility'] as String? ?? '',
      mobileId: json['Mobile_ID'] as String? ?? '',
      updatedBy: json['Updated_By'] as String? ?? '',
      updatedOn: json['Updated_On'] as String? ?? '',
      sourceId: json['SourceID'] as String? ?? '',
      totalRecords: json['TotalRecords'] as String? ?? '',
      totalPageSize: json['TotalPageSize'] as String? ?? '',
      hBIGDate: json['HBIG_Date'] as String? ?? '',
      rowNumber: json['RowNumber'] as String? ?? '',
      sNo: json['SNo'] as String? ?? '',
      stateCode: json['State_Code'] as String? ?? '',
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
      infantId: json['Infant_Id'] as String? ?? '',
    );

Map<String, dynamic> _$MotherInfantToJson(MotherInfant instance) =>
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
      'Infant_Id': instance.infantId,
      'Infant_No': instance.infantNo,
      'Infant_Name': instance.infantName,
      'Infant_Term': instance.infantTerm,
      'Baby_Cried_Immediately_At_Birth': instance.babyCriedImmediatelyAtBirth,
      'Resucitation_Done': instance.reSucitationDone,
      'Any_Defect_Seen_At_Birth': instance.anyDefectSeenAtBirth,
      'Gender_Infant': instance.genderInfant,
      'Weight': instance.weight,
      'Breast_Feeding': instance.breastFeeding,
      'OPV_Date': instance.oPVDate,
      'BCG_Date': instance.bCGDate,
      'HEP_B_Date': instance.hEPBDate,
      'Vit_K_Date': instance.vitKDate,
      'ANM_ID': instance.aNMId,
      'ASHA_ID': instance.aSHAId,
      'Case_no': instance.caseNo,
      'IP_address': instance.iPAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Inj_Corticosteriods_Given': instance.injCorticosteriodsGiven,
      'Higher_Facility': instance.higherFacility,
      'Mobile_ID': instance.mobileId,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'SourceID': instance.sourceId,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
      'HBIG_Date': instance.hBIGDate,
    };
