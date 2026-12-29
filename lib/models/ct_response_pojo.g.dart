// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ct_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CTResponsePojo _$CTResponsePojoFromJson(Map<String, dynamic> json) =>
    CTResponsePojo(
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

Map<String, dynamic> _$CTResponsePojoToJson(CTResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      childTracking: (json['child_tracking'] as List<dynamic>?)
              ?.map(
                  (e) => ChildTrackingList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'child_tracking': instance.childTracking.map((e) => e.toJson()).toList(),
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

ChildTrackingList _$ChildTrackingListFromJson(Map<String, dynamic> json) =>
    ChildTrackingList(
      rowNumber: json['RowNumber'] == null ? '' : safeString(json['RowNumber']),
      sNo: json['SNo'] == null ? '' : safeString(json['SNo']),
      stateCode:
          json['State_Code'] == null ? '' : safeString(json['State_Code']),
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
      registrationNo: json['Registration_no'] == null
          ? ''
          : safeString(json['Registration_no']),
      immuCode: json['Immu_code'] == null ? '' : safeString(json['Immu_code']),
      immuDate: json['Immu_date'] == null ? '' : safeString(json['Immu_date']),
      immuSource:
          json['Immu_Source'] == null ? '' : safeString(json['Immu_Source']),
      aefiSerious:
          json['AEFI_Serious'] == null ? '' : safeString(json['AEFI_Serious']),
      seriousReason: json['Serious_Reason'] == null
          ? ''
          : safeString(json['Serious_Reason']),
      vacName: json['Vac_Name'] == null ? '' : safeString(json['Vac_Name']),
      vacBatch: json['Vac_batch'] == null ? '' : safeString(json['Vac_batch']),
      vacExpDate:
          json['Vac_exp_date'] == null ? '' : safeString(json['Vac_exp_date']),
      vacManuf: json['Vac_manuf'] == null ? '' : safeString(json['Vac_manuf']),
      anmId: json['ANM_ID'] == null ? '' : safeString(json['ANM_ID']),
      ashaId: json['ASHA_ID'] == null ? '' : safeString(json['ASHA_ID']),
      ipAddress:
          json['IP_address'] == null ? '' : safeString(json['IP_address']),
      createdBy:
          json['Created_by'] == null ? '' : safeString(json['Created_by']),
      createdOn:
          json['Created_On'] == null ? '' : safeString(json['Created_On']),
      remarks: json['Remarks'] == null ? '' : safeString(json['Remarks']),
      reasonClosure: json['Reason_closure'] == null
          ? ''
          : safeString(json['Reason_closure']),
      deathReason:
          json['Death_reason'] == null ? '' : safeString(json['Death_reason']),
      otherDeathReason: json['Other_Death_reason'] == null
          ? ''
          : safeString(json['Other_Death_reason']),
      closureRemarks: json['Closure_Remarks'] == null
          ? ''
          : safeString(json['Closure_Remarks']),
      nonSeriousReason: json['NonSerious_Reason'] == null
          ? ''
          : safeString(json['NonSerious_Reason']),
      fullyImmunized: json['Fully_Immunized'] == null
          ? ''
          : safeString(json['Fully_Immunized']),
      receivedAllVaccines: json['Received_AllVaccines'] == null
          ? ''
          : safeString(json['Received_AllVaccines']),
      deathPlace:
          json['DeathPlace'] == null ? '' : safeString(json['DeathPlace']),
      deathDate: json['DeathDate'] == null ? '' : safeString(json['DeathDate']),
      mobileId: json['Mobile_ID'] == null ? '' : safeString(json['Mobile_ID']),
      updatedBy:
          json['Updated_By'] == null ? '' : safeString(json['Updated_By']),
      updatedOn:
          json['Updated_On'] == null ? '' : safeString(json['Updated_On']),
      idNo: json['ID_No'] == null ? '' : safeString(json['ID_No']),
      sourceId: json['SourceID'] == null ? '' : safeString(json['SourceID']),
      caseClosure:
          json['Case_closure'] == null ? '' : safeString(json['Case_closure']),
      reasonClosureOther: json['Reason_closure_Other'] == null
          ? ''
          : safeString(json['Reason_closure_Other']),
      delUpdateDate: json['Del_Update_date'] == null
          ? ''
          : safeString(json['Del_Update_date']),
      totalRecords:
          json['TotalRecords'] == null ? '' : safeString(json['TotalRecords']),
      totalPageSize: json['TotalPageSize'] == null
          ? ''
          : safeString(json['TotalPageSize']),
    );

Map<String, dynamic> _$ChildTrackingListToJson(ChildTrackingList instance) =>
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
      'Registration_no': instance.registrationNo,
      'Immu_code': instance.immuCode,
      'Immu_date': instance.immuDate,
      'Immu_Source': instance.immuSource,
      'AEFI_Serious': instance.aefiSerious,
      'Serious_Reason': instance.seriousReason,
      'Vac_Name': instance.vacName,
      'Vac_batch': instance.vacBatch,
      'Vac_exp_date': instance.vacExpDate,
      'Vac_manuf': instance.vacManuf,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'IP_address': instance.ipAddress,
      'Created_by': instance.createdBy,
      'Created_On': instance.createdOn,
      'Remarks': instance.remarks,
      'Reason_closure': instance.reasonClosure,
      'Death_reason': instance.deathReason,
      'Other_Death_reason': instance.otherDeathReason,
      'Closure_Remarks': instance.closureRemarks,
      'NonSerious_Reason': instance.nonSeriousReason,
      'Fully_Immunized': instance.fullyImmunized,
      'Received_AllVaccines': instance.receivedAllVaccines,
      'DeathPlace': instance.deathPlace,
      'DeathDate': instance.deathDate,
      'Mobile_ID': instance.mobileId,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'ID_No': instance.idNo,
      'SourceID': instance.sourceId,
      'Case_closure': instance.caseClosure,
      'Reason_closure_Other': instance.reasonClosureOther,
      'Del_Update_date': instance.delUpdateDate,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
    };
