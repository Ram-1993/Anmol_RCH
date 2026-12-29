// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cr_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CRResponsePojo _$CRResponsePojoFromJson(Map<String, dynamic> json) =>
    CRResponsePojo(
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

Map<String, dynamic> _$CRResponsePojoToJson(CRResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result,
      'data': instance.data,
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      status: json['status'] as String,
      status_code: json['status_code'] as String,
      msg: json['msg'] as String,
    );

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
      'status': instance.status,
      'status_code': instance.status_code,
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
      childRegistration: (json['child_registration'] as List<dynamic>?)
              ?.map(
                  (e) => ChildRegistration.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'child_registration': instance.childRegistration,
    };

ChildRegistration _$ChildRegistrationFromJson(Map<String, dynamic> json) =>
    ChildRegistration(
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
      registrationNo: json['Registration_no'] as String? ?? '',
      registerSrno: json['Register_srno'] as String? ?? '',
      financialYr: json['Financial_Yr'] as String? ?? '',
      financialYear: json['Financial_Year'] as String? ?? '',
      registrationDate: json['Registration_Date'] as String? ?? '',
      nameChild: json['Name_Child'] as String? ?? '',
      gender: json['Gender'] as String? ?? '',
      birthDate: json['Birth_Date'] as String? ?? '',
      birthPlace: json['Birth_place'] as String? ?? '',
      motherRegNo: json['Mother_Reg_no'] as String? ?? '',
      motherIdNo: json['Mother_ID_No'] as String? ?? '',
      idNo: json['ID_No'] as String? ?? '',
      nameMother: json['Name_Mother'] as String? ?? '',
      landlineNo: json['Landline_no'] as String? ?? '',
      mobileNo: json['Mobile_no'] as String? ?? '',
      address: json['Address'] as String? ?? '',
      religionCode: json['Religion_code'] as String? ?? '',
      caste: json['Caste'] as String? ?? '',
      identityType: json['Identity_type'] as String? ?? '',
      identityNumber: json['Identity_number'] as String? ?? '',
      anmId: json['ANM_ID'] as String? ?? '',
      ashaId: json['ASHA_ID'] as String? ?? '',
      ipAddress: json['IP_address'] as String? ?? '',
      createdBy: json['Created_By'] as String? ?? '',
      createdOn: json['Created_On'] as String? ?? '',
      deleteMother: json['Delete_mother'] as String? ?? '',
      reasonForDeletion: json['ReasonForDeletion'] as String? ?? '',
      deletedOn: json['DeletedOn'] as String? ?? '',
      nameFather: json['Name_Father'] as String? ?? '',
      mobileRelatesTo: json['Mobile_Relates_To'] as String? ?? '',
      weight: (json['Weight'] as num?)?.toDouble() ?? 0.0,
      deliveryLocation: json['Delivery_Location'] as String? ?? '',
      deliveryLocationId: json['DeliveryLocationID'] as String? ?? '',
      updatedOn: json['Updated_On'] as String? ?? '',
      updatedBy: json['Updated_By'] as String? ?? '',
      mobileId: json['Mobile_ID'] as String? ?? '',
      sourceId: json['SourceID'] as String? ?? '',
      childEid: json['Child_EID'] as String? ?? '',
      childEidt: json['Child_EIDT'] as String? ?? '',
      childAadharNo: json['Child_Aadhar_No'] as String? ?? '',
      birthCertificateReceived:
          json['Birth_Certificate_Received'] as String? ?? '',
      entryType: json['Entry_Type'] as String? ?? '',
      fullyImmunized: json['Fully_Immunized'] as String? ?? '',
      receivedAllVaccines: json['Received_AllVaccines'] as String? ?? '',
      birthCertificateNo: json['Birth_CertificateNo'] as String? ?? '',
      caseNo: json['Case_no'] as String? ?? '',
      totalRecords: json['TotalRecords'] as String? ?? '',
      qrCode: json['QRcode'] as String? ?? '',
      totalPageSize: json['TotalPageSize'] as String? ?? '',
      pvtg: json['Is_PVTG'] as String? ?? '',
      hbigDate: json['HBIG_Date'] as String? ?? '',
    );

Map<String, dynamic> _$ChildRegistrationToJson(ChildRegistration instance) =>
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
      'Register_srno': instance.registerSrno,
      'Financial_Yr': instance.financialYr,
      'Financial_Year': instance.financialYear,
      'Registration_Date': instance.registrationDate,
      'Name_Child': instance.nameChild,
      'Gender': instance.gender,
      'Birth_Date': instance.birthDate,
      'Birth_place': instance.birthPlace,
      'Mother_Reg_no': instance.motherRegNo,
      'Mother_ID_No': instance.motherIdNo,
      'ID_No': instance.idNo,
      'Name_Mother': instance.nameMother,
      'Landline_no': instance.landlineNo,
      'Mobile_no': instance.mobileNo,
      'Address': instance.address,
      'Religion_code': instance.religionCode,
      'Caste': instance.caste,
      'Identity_type': instance.identityType,
      'Identity_number': instance.identityNumber,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Delete_mother': instance.deleteMother,
      'ReasonForDeletion': instance.reasonForDeletion,
      'DeletedOn': instance.deletedOn,
      'Name_Father': instance.nameFather,
      'Mobile_Relates_To': instance.mobileRelatesTo,
      'Weight': instance.weight,
      'Delivery_Location': instance.deliveryLocation,
      'DeliveryLocationID': instance.deliveryLocationId,
      'Updated_On': instance.updatedOn,
      'Updated_By': instance.updatedBy,
      'Mobile_ID': instance.mobileId,
      'SourceID': instance.sourceId,
      'Child_EID': instance.childEid,
      'Child_EIDT': instance.childEidt,
      'Child_Aadhar_No': instance.childAadharNo,
      'Birth_Certificate_Received': instance.birthCertificateReceived,
      'Entry_Type': instance.entryType,
      'Fully_Immunized': instance.fullyImmunized,
      'Received_AllVaccines': instance.receivedAllVaccines,
      'Birth_CertificateNo': instance.birthCertificateNo,
      'Case_no': instance.caseNo,
      'TotalRecords': instance.totalRecords,
      'QRcode': instance.qrCode,
      'TotalPageSize': instance.totalPageSize,
      'Is_PVTG': instance.pvtg,
      'HBIG_Date': instance.hbigDate,
    };
