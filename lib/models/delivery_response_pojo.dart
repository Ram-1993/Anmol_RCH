import 'package:json_annotation/json_annotation.dart';

part 'delivery_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class DeliveryResponsePojo {
  final Message? message;
  final Result? result;
  final Data? data;

  DeliveryResponsePojo({
    required this.message,
    required this.result,
    required this.data,
  });

  factory DeliveryResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$DeliveryResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryResponsePojoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(defaultValue: [])
  final List<MotherDelivery> motherDelivery;

  const Data({this.motherDelivery = const []});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Message {

  final String status;

  @JsonKey(name: 'status_code', defaultValue: "")
  final String statusCode;

  final String msg;

  const Message({required this.status, required this.statusCode, required this.msg});

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);
}

@JsonSerializable()
class Result {
  final String count;

  @JsonKey(name: 'total_records', defaultValue: "")
  final String totalRecords;

  const Result({required this.count, required this.totalRecords});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class MotherDelivery {
  @JsonKey(name: 'RowNumber', defaultValue: "")
  final String rowNumber;

  @JsonKey(name: 'SNo', defaultValue: "")
  final String sNo;

  @JsonKey(name: 'State_Code', defaultValue: "")
  final String stateCode;

  @JsonKey(name: 'District_Code', defaultValue: "")
  final String districtCode;

  @JsonKey(name: 'Rural_Urban', defaultValue: "")
  final String ruralUrban;

  @JsonKey(name: 'HealthBlock_Code', defaultValue: "")
  final String healthBlockCode;

  @JsonKey(name: 'Taluka_Code', defaultValue: "")
  final String talukaCode;

  @JsonKey(name: 'HealthFacility_Type', defaultValue: "")
  final String healthFacilityType;

  @JsonKey(name: 'HealthFacility_Code', defaultValue: "")
  final String healthFacilityCode;

  @JsonKey(name: 'HealthSubFacility_Code', defaultValue: "")
  final String healthSubFacilityCode;

  @JsonKey(name: 'Village_Code', defaultValue: "")
  final String villageCode;

  @JsonKey(name: 'Financial_Yr', defaultValue: "")
  final String financialYr;

  @JsonKey(name: 'Financial_Year', defaultValue: "")
  final String financialYear;

  @JsonKey(name: 'Registration_no', defaultValue: "")
  final String registrationNo;

  @JsonKey(name: 'ID_No', defaultValue: "")
  final String idNo;

  @JsonKey(name: 'Delivery_date', defaultValue: "")
  final String deliveryDate;

  @JsonKey(name: 'Delivery_Place', defaultValue: "")
  final String deliveryPlace;

  @JsonKey(name: 'Delivery_Location', defaultValue: "")
  final String deliveryLocation;

  @JsonKey(name: 'Delivery_Conducted_By', defaultValue: "")
  final String deliveryConductedBy;

  @JsonKey(name: 'Delivery_Conducted_Other', defaultValue: "")
  final String deliveryConductedOther;

  @JsonKey(name: 'Delivery_Type', defaultValue: "")
  final String deliveryType;

  @JsonKey(name: 'Delivery_Comp1', defaultValue: "")
  final String deliveryComp1;

  @JsonKey(name: 'Delivery_Comp2', defaultValue: "")
  final String deliveryComp2;

  @JsonKey(name: 'Delivery_Comp3', defaultValue: "")
  final String deliveryComp3;

  @JsonKey(name: 'Delivery_Comp4', defaultValue: "")
  final String deliveryComp4;

  @JsonKey(name: 'Death_Cause', defaultValue: "")
  final String deathCause;

  @JsonKey(name: 'Death_Other', defaultValue: "")
  final String deathOther;

  @JsonKey(name: 'Delivery_Outcomes', defaultValue: "")
  final String deliveryOutcomes;

  @JsonKey(name: 'Discharge_Date', defaultValue: "")
  final String dischargeDate;

  @JsonKey(name: 'JSY_Benificiary', defaultValue: "")
  final String jsyBeneficiary;

  @JsonKey(name: 'JSY_Paid_Date', defaultValue: "")
  final String jsyPaidDate;

  @JsonKey(name: 'JSY_Cheque_no', defaultValue: "")
  final String jsyChequeNo;

  @JsonKey(name: 'ANM_ID', defaultValue: "")
  final String anmId;

  @JsonKey(name: 'ASHA_ID', defaultValue: "")
  final String ashaId;

  @JsonKey(name: 'Case_no', defaultValue: "")
  final String caseNo;

  @JsonKey(name: 'IP_address', defaultValue: "")
  final String ipAddress;

  @JsonKey(name: 'Created_By', defaultValue: "")
  final String createdBy;

  @JsonKey(name: 'Created_On', defaultValue: "")
  final String createdOn;

  @JsonKey(name: 'Delivery_Time', defaultValue: "")
  final String deliveryTime;

  @JsonKey(name: 'Discharge_Time', defaultValue: "")
  final String dischargeTime;

  @JsonKey(name: 'Higher_Facility', defaultValue: "")
  final String higherFacility;

  @JsonKey(name: 'Delivery_Comp5', defaultValue: "")
  final String deliveryComp5;

  @JsonKey(name: 'Other_Comp', defaultValue: "")
  final String otherComp;

  @JsonKey(name: 'DeliveryLocationID', defaultValue: "")
  final String deliveryLocationId;

  @JsonKey(name: 'LiveBirth', defaultValue: "")
  final String liveBirth;

  @JsonKey(name: 'StillBirth', defaultValue: "")
  final String stillBirth;

  @JsonKey(name: 'Delivery_Complication', defaultValue: "")
  final String deliveryComplication;

  @JsonKey(name: 'Mobile_ID', defaultValue: "")
  final String mobileId;

  @JsonKey(name: 'Delivery_Comp_Length', defaultValue: "")
  final String deliveryCompLength;

  @JsonKey(name: 'Updated_By', defaultValue: "")
  final String updatedBy;

  @JsonKey(name: 'Updated_On', defaultValue: "")
  final String updatedOn;

  @JsonKey(name: 'SourceID', defaultValue: "")
  final String sourceId;

  @JsonKey(name: 'ReRegDone', defaultValue: "")
  final String reRegDone;

  @JsonKey(name: 'TotalRecords', defaultValue: "")
  final String totalRecords;

  @JsonKey(name: 'TotalPageSize', defaultValue: "")
  final String totalPageSize;

  const MotherDelivery({
    required this.rowNumber,
    required this.sNo,
    required this.stateCode,
    required this.districtCode,
    required this.ruralUrban,
    required this.healthBlockCode,
    required this.talukaCode,
    required this.healthFacilityType,
    required this.healthFacilityCode,
    required this.healthSubFacilityCode,
    required this.villageCode,
    required this.financialYr,
    required this.financialYear,
    required this.registrationNo,
    required  this.idNo,
    required  this.deliveryDate,
    required this.deliveryPlace,
    required this.deliveryLocation,
    required this.deliveryConductedBy,
    required this.deliveryConductedOther,
    required this.deliveryType,
    required this.deliveryComp1,
    required this.deliveryComp2,
    required this.deliveryComp3,
    required this.deliveryComp4,
    required  this.deathCause,
    required this.deathOther,
    required this.deliveryOutcomes,
    required this.dischargeDate,
    required this.jsyBeneficiary,
    required this.jsyPaidDate,
    required this.jsyChequeNo,
    required this.anmId,
    required this.ashaId,
    required this.caseNo,
    required this.ipAddress,
    required this.createdBy,
    required this.createdOn,
    required this.deliveryTime,
    required this.dischargeTime,
    required this.higherFacility,
    required this.deliveryComp5,
    required this.otherComp,
    required this.deliveryLocationId,
    required this.liveBirth,
    required this.stillBirth,
    required this.deliveryComplication,
    required this.mobileId,
    required this.deliveryCompLength,
    required this.updatedBy,
    required this.updatedOn,
    required this.sourceId,
    required this.reRegDone,
    required this.totalRecords,
    required this.totalPageSize,
  });

  factory MotherDelivery.fromJson(Map<String, dynamic> json) =>
      _$MotherDeliveryFromJson(json);

  Map<String, dynamic> toJson() => _$MotherDeliveryToJson(this);
}
