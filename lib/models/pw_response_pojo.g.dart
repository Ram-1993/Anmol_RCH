// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pw_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PwResponsePojo _$PwResponsePojoFromJson(Map<String, dynamic> json) =>
    PwResponsePojo(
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

Map<String, dynamic> _$PwResponsePojoToJson(PwResponsePojo instance) =>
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
      motherRegistration: (json['motherRegistration'] as List<dynamic>?)
              ?.map(
                  (e) => MotherRegistration.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'motherRegistration': instance.motherRegistration,
    };

MotherRegistration _$MotherRegistrationFromJson(Map<String, dynamic> json) =>
    MotherRegistration(
      registerSrno: json['Register_srno'] as String? ?? '',
      namePw: json['Name_PW'] as String? ?? '',
      nameH: json['Name_H'] as String? ?? '',
      address: json['Address'] as String? ?? '',
      registrationDate: json['Registration_Date'] as String? ?? '',
      mobileNo: json['Mobile_No'] as String? ?? '',
      mobileRelatesTo: json['Mobile_Relates_To'] as String? ?? '',
      religionCode: json['Religion_code'] as String? ?? '',
      caste: json['Caste'] as String? ?? '',
      bplApl: json['BPL_APL'] as String? ?? '',
      birthDate: json['Birth_Date'] as String? ?? '',
      age: json['Age'] as String? ?? '',
      height: json['Height'] as String? ?? '',
      flag: json['Flag'] as bool? ?? false,
      jsyBeneficiary: json['JSY_Beneficiary'] as String? ?? '',
      jsyPaymentReceived: json['JSY_Payment_Received'] as String? ?? '',
      deleteMother: json['Delete_Mother'] as String? ?? '',
      reasonForDeletion: json['ReasonForDeletion'] as String? ?? '',
      deletedOn: json['DeletedOn'] as String? ?? '',
      pregnancyWeeks: json['PregnancyWeeks'] as String? ?? '',
      cpsmsFlag: json['CPSMS_Flag'] as String? ?? '',
      entryType: json['Entry_Type'] as String? ?? '',
      healthIdNumber: json['HealthIdNumber'] as String? ?? '',
      healthId: json['HealthId'] as String? ?? '',
      qrCode: json['QRcode'] as String? ?? '',
      pvtg: json['Is_PVTG'] as String? ?? '',
      anmId: json['ANM_ID'] as String? ?? '',
      ashaId: json['ASHA_ID'] as String? ?? '',
      ipAddress: json['IP_address'] as String? ?? '',
      mobileId: json['Mobile_ID'] as String? ?? '',
      sourceId: json['SourceID'] as String? ?? '',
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

Map<String, dynamic> _$MotherRegistrationToJson(MotherRegistration instance) =>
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
      'Register_srno': instance.registerSrno,
      'Name_PW': instance.namePw,
      'Name_H': instance.nameH,
      'Address': instance.address,
      'Registration_Date': instance.registrationDate,
      'Mobile_No': instance.mobileNo,
      'Mobile_Relates_To': instance.mobileRelatesTo,
      'Religion_code': instance.religionCode,
      'Caste': instance.caste,
      'BPL_APL': instance.bplApl,
      'Birth_Date': instance.birthDate,
      'Age': instance.age,
      'Height': instance.height,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'IP_address': instance.ipAddress,
      'Flag': instance.flag,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'JSY_Beneficiary': instance.jsyBeneficiary,
      'JSY_Payment_Received': instance.jsyPaymentReceived,
      'Delete_Mother': instance.deleteMother,
      'ReasonForDeletion': instance.reasonForDeletion,
      'DeletedOn': instance.deletedOn,
      'PregnancyWeeks': instance.pregnancyWeeks,
      'Updated_On': instance.updatedOn,
      'Updated_By': instance.updatedBy,
      'CPSMS_Flag': instance.cpsmsFlag,
      'Mobile_ID': instance.mobileId,
      'SourceID': instance.sourceId,
      'Entry_Type': instance.entryType,
      'HealthIdNumber': instance.healthIdNumber,
      'HealthId': instance.healthId,
      'QRcode': instance.qrCode,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
      'Is_PVTG': instance.pvtg,
    };
