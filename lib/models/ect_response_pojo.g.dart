// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ect_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EctResponsePojo _$EctResponsePojoFromJson(Map<String, dynamic> json) =>
    EctResponsePojo(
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

Map<String, dynamic> _$EctResponsePojoToJson(EctResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      ecTracking: (json['ec_tracking'] as List<dynamic>)
          .map((e) => EcTrackingData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'ec_tracking': instance.ecTracking.map((e) => e.toJson()).toList(),
    };

EcTrackingData _$EcTrackingDataFromJson(Map<String, dynamic> json) =>
    EcTrackingData(
      rowNumber: (json['RowNumber'] as num?)?.toInt() ?? 0,
      sno: (json['SNO'] as num?)?.toInt() ?? 0,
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
      visitDate: json['VisitDate'] as String? ?? '',
      visitNo: (json['Visit_No'] as num?)?.toInt() ?? 0,
      method: json['Method'] as String? ?? '',
      other: json['Other'] as String? ?? '',
      anmId: (json['ANM_ID'] as num?)?.toInt() ?? 0,
      ashaId: (json['ASHA_ID'] as num?)?.toInt() ?? 0,
      caseNo: (json['Case_no'] as num?)?.toInt() ?? 0,
      ipAddress: json['IP_address'] as String? ?? '',
      createdBy: (json['Created_By'] as num?)?.toInt() ?? 0,
      createdOn: json['Created_On'] as String? ?? '',
      pregnant: json['Pregnant'] as String? ?? '',
      pregnantTest: json['Pregnant_test'] as String? ?? '',
      mobileId: (json['Mobile_ID'] as num?)?.toInt() ?? 0,
      updatedBy: (json['Updated_By'] as num?)?.toInt() ?? 0,
      updatedOn: json['Updated_On'] as String? ?? '',
      sourceId: (json['SourceID'] as num?)?.toInt() ?? 0,
      methodRecdDate: json['Method_recd_date'] as String?,
      totalRecords: (json['TotalRecords'] as num?)?.toInt() ?? 0,
      totalPageSize: (json['TotalPageSize'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$EcTrackingDataToJson(EcTrackingData instance) =>
    <String, dynamic>{
      'RowNumber': instance.rowNumber,
      'SNO': instance.sno,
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
      'VisitDate': instance.visitDate,
      'Visit_No': instance.visitNo,
      'Method': instance.method,
      'Other': instance.other,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Pregnant': instance.pregnant,
      'Pregnant_test': instance.pregnantTest,
      'Mobile_ID': instance.mobileId,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'SourceID': instance.sourceId,
      'Method_recd_date': instance.methodRecdDate,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String?,
      statusCode: json['status_code'] as String?,
      msg: json['msg'] as String?,
    );

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'msg': instance.msg,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      count: json['count'] as String?,
      totalRecords: json['total_records'] as String?,
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'count': instance.count,
      'total_records': instance.totalRecords,
    };
