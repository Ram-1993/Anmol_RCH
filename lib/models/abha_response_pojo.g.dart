// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abha_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbhaResponsePojo _$AbhaResponsePojoFromJson(Map<String, dynamic> json) =>
    AbhaResponsePojo(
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

Map<String, dynamic> _$AbhaResponsePojoToJson(AbhaResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String,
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

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      abhaRegistration: (json['abhaRegistration'] as List<dynamic>?)
              ?.map((e) => AbhaRegistration.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'abhaRegistration':
          instance.abhaRegistration.map((e) => e.toJson()).toList(),
    };

AbhaRegistration _$AbhaRegistrationFromJson(Map<String, dynamic> json) =>
    AbhaRegistration(
      rowNumber: json['RowNumber'] as String? ?? '',
      stateCode: json['State_Code'] as String? ?? '',
      districtCode: json['District_Code'] as String? ?? '',
      healthBlockCode: json['HealthBlock_Code'] as String? ?? '',
      talukaCode: json['Taluka_Code'] as String? ?? '',
      healthFacilityCode: json['HealthFacility_Code'] as String? ?? '',
      healthSubFacilityCode: json['HealthSubFacility_Code'] as String? ?? '',
      villageCode: json['Village_Code'] as String? ?? '',
      registrationNo: json['Registration_no'] as String? ?? '',
      caseNo: json['Case_no'] as String? ?? '',
      healthId: json['HealthId'] as String? ?? '',
      healthIdNumber: json['HealthIdNumber'] as String? ?? '',
      namePW: json['Name_PW'] as String? ?? '',
      birthDate: json['Birth_Date'] as String? ?? '',
      address: json['Address'] as String? ?? '',
      registrationDate: json['Registration_Date'] as String? ?? '',
      ipAddress: json['IP_address'] as String? ?? '',
      createdBy: json['Created_By'] as String? ?? '',
      createdOn: json['Created_On'] as String? ?? '',
      isConsentGiven: json['Is_Consent_given'] as String? ?? '',
      hidLinkedDate: json['HID_linked_date'] as String? ?? '',
      nameAsAbha: json['Name_as_ABHA'] as String? ?? '',
      dobAsAbha: json['DOB_as_ABHA'] as String? ?? '',
      mobileNoAsAbha: json['Mobile_no_as_ABHA'] as String? ?? '',
      nameMatchScoreAsAbha: json['Name_match_score_as_ABHA'] as String? ?? '',
      approvedAbhaLogic: json['Approved_ABHA_Logic'] as String? ?? '',
      sourceId: json['SourceID'] as String? ?? '',
      totalRecords: json['TotalRecords'] as String? ?? '',
      totalPageSize: json['TotalPageSize'] as String? ?? '',
      stateCodeRch: json['state_code_rch'] as String? ?? '',
      districtCodeRch: json['district_code_rch'] as String? ?? '',
      healthblockCodeRch: json['healthblock_code_rch'] as String? ?? '',
      healthfacilityCodeRch: json['healthfacility_code_rch'] as String? ?? '',
      healthsubfacilityCodeRch:
          json['healthsubfacility_code_rch'] as String? ?? '',
      villageCodeRch: json['village_code_rch'] as String? ?? '',
    );

Map<String, dynamic> _$AbhaRegistrationToJson(AbhaRegistration instance) =>
    <String, dynamic>{
      'RowNumber': instance.rowNumber,
      'State_Code': instance.stateCode,
      'District_Code': instance.districtCode,
      'HealthBlock_Code': instance.healthBlockCode,
      'Taluka_Code': instance.talukaCode,
      'HealthFacility_Code': instance.healthFacilityCode,
      'HealthSubFacility_Code': instance.healthSubFacilityCode,
      'Village_Code': instance.villageCode,
      'Registration_no': instance.registrationNo,
      'Case_no': instance.caseNo,
      'HealthId': instance.healthId,
      'HealthIdNumber': instance.healthIdNumber,
      'Name_PW': instance.namePW,
      'Birth_Date': instance.birthDate,
      'Address': instance.address,
      'Registration_Date': instance.registrationDate,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Is_Consent_given': instance.isConsentGiven,
      'HID_linked_date': instance.hidLinkedDate,
      'Name_as_ABHA': instance.nameAsAbha,
      'DOB_as_ABHA': instance.dobAsAbha,
      'Mobile_no_as_ABHA': instance.mobileNoAsAbha,
      'Name_match_score_as_ABHA': instance.nameMatchScoreAsAbha,
      'Approved_ABHA_Logic': instance.approvedAbhaLogic,
      'SourceID': instance.sourceId,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
      'state_code_rch': instance.stateCodeRch,
      'district_code_rch': instance.districtCodeRch,
      'healthblock_code_rch': instance.healthblockCodeRch,
      'healthfacility_code_rch': instance.healthfacilityCodeRch,
      'healthsubfacility_code_rch': instance.healthsubfacilityCodeRch,
      'village_code_rch': instance.villageCodeRch,
    };
