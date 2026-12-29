// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_response_pojo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryResponsePojo _$DeliveryResponsePojoFromJson(
        Map<String, dynamic> json) =>
    DeliveryResponsePojo(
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

Map<String, dynamic> _$DeliveryResponsePojoToJson(
        DeliveryResponsePojo instance) =>
    <String, dynamic>{
      'message': instance.message?.toJson(),
      'result': instance.result?.toJson(),
      'data': instance.data?.toJson(),
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      motherDelivery: (json['motherDelivery'] as List<dynamic>?)
              ?.map((e) => MotherDelivery.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'motherDelivery': instance.motherDelivery.map((e) => e.toJson()).toList(),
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

MotherDelivery _$MotherDeliveryFromJson(Map<String, dynamic> json) =>
    MotherDelivery(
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
      deliveryDate: json['Delivery_date'] as String? ?? '',
      deliveryPlace: json['Delivery_Place'] as String? ?? '',
      deliveryLocation: json['Delivery_Location'] as String? ?? '',
      deliveryConductedBy: json['Delivery_Conducted_By'] as String? ?? '',
      deliveryConductedOther: json['Delivery_Conducted_Other'] as String? ?? '',
      deliveryType: json['Delivery_Type'] as String? ?? '',
      deliveryComp1: json['Delivery_Comp1'] as String? ?? '',
      deliveryComp2: json['Delivery_Comp2'] as String? ?? '',
      deliveryComp3: json['Delivery_Comp3'] as String? ?? '',
      deliveryComp4: json['Delivery_Comp4'] as String? ?? '',
      deathCause: json['Death_Cause'] as String? ?? '',
      deathOther: json['Death_Other'] as String? ?? '',
      deliveryOutcomes: json['Delivery_Outcomes'] as String? ?? '',
      dischargeDate: json['Discharge_Date'] as String? ?? '',
      jsyBeneficiary: json['JSY_Benificiary'] as String? ?? '',
      jsyPaidDate: json['JSY_Paid_Date'] as String? ?? '',
      jsyChequeNo: json['JSY_Cheque_no'] as String? ?? '',
      anmId: json['ANM_ID'] as String? ?? '',
      ashaId: json['ASHA_ID'] as String? ?? '',
      caseNo: json['Case_no'] as String? ?? '',
      ipAddress: json['IP_address'] as String? ?? '',
      createdBy: json['Created_By'] as String? ?? '',
      createdOn: json['Created_On'] as String? ?? '',
      deliveryTime: json['Delivery_Time'] as String? ?? '',
      dischargeTime: json['Discharge_Time'] as String? ?? '',
      higherFacility: json['Higher_Facility'] as String? ?? '',
      deliveryComp5: json['Delivery_Comp5'] as String? ?? '',
      otherComp: json['Other_Comp'] as String? ?? '',
      deliveryLocationId: json['DeliveryLocationID'] as String? ?? '',
      liveBirth: json['LiveBirth'] as String? ?? '',
      stillBirth: json['StillBirth'] as String? ?? '',
      deliveryComplication: json['Delivery_Complication'] as String? ?? '',
      mobileId: json['Mobile_ID'] as String? ?? '',
      deliveryCompLength: json['Delivery_Comp_Length'] as String? ?? '',
      updatedBy: json['Updated_By'] as String? ?? '',
      updatedOn: json['Updated_On'] as String? ?? '',
      sourceId: json['SourceID'] as String? ?? '',
      reRegDone: json['ReRegDone'] as String? ?? '',
      totalRecords: json['TotalRecords'] as String? ?? '',
      totalPageSize: json['TotalPageSize'] as String? ?? '',
    );

Map<String, dynamic> _$MotherDeliveryToJson(MotherDelivery instance) =>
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
      'Delivery_date': instance.deliveryDate,
      'Delivery_Place': instance.deliveryPlace,
      'Delivery_Location': instance.deliveryLocation,
      'Delivery_Conducted_By': instance.deliveryConductedBy,
      'Delivery_Conducted_Other': instance.deliveryConductedOther,
      'Delivery_Type': instance.deliveryType,
      'Delivery_Comp1': instance.deliveryComp1,
      'Delivery_Comp2': instance.deliveryComp2,
      'Delivery_Comp3': instance.deliveryComp3,
      'Delivery_Comp4': instance.deliveryComp4,
      'Death_Cause': instance.deathCause,
      'Death_Other': instance.deathOther,
      'Delivery_Outcomes': instance.deliveryOutcomes,
      'Discharge_Date': instance.dischargeDate,
      'JSY_Benificiary': instance.jsyBeneficiary,
      'JSY_Paid_Date': instance.jsyPaidDate,
      'JSY_Cheque_no': instance.jsyChequeNo,
      'ANM_ID': instance.anmId,
      'ASHA_ID': instance.ashaId,
      'Case_no': instance.caseNo,
      'IP_address': instance.ipAddress,
      'Created_By': instance.createdBy,
      'Created_On': instance.createdOn,
      'Delivery_Time': instance.deliveryTime,
      'Discharge_Time': instance.dischargeTime,
      'Higher_Facility': instance.higherFacility,
      'Delivery_Comp5': instance.deliveryComp5,
      'Other_Comp': instance.otherComp,
      'DeliveryLocationID': instance.deliveryLocationId,
      'LiveBirth': instance.liveBirth,
      'StillBirth': instance.stillBirth,
      'Delivery_Complication': instance.deliveryComplication,
      'Mobile_ID': instance.mobileId,
      'Delivery_Comp_Length': instance.deliveryCompLength,
      'Updated_By': instance.updatedBy,
      'Updated_On': instance.updatedOn,
      'SourceID': instance.sourceId,
      'ReRegDone': instance.reRegDone,
      'TotalRecords': instance.totalRecords,
      'TotalPageSize': instance.totalPageSize,
    };
