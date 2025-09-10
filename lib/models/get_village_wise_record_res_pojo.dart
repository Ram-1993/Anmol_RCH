import 'package:json_annotation/json_annotation.dart';

import '../utils/safe_convert.dart';

part 'get_village_wise_record_res_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class GetVillageWiseRecordResPojo {
  bool? status;
  @JsonKey(name: 'status_code')
  String? statusCode;
  String? message;
  VillageData? data;

  GetVillageWiseRecordResPojo({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory GetVillageWiseRecordResPojo.fromJson(Map<String, dynamic> json) {
    return GetVillageWiseRecordResPojo(
      status: json['status'] as bool?,
      statusCode: json['status_code'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? VillageData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'status_code': statusCode,
    'message': message,
    'data': data?.toJson(),
  };
}

class VillageData {
  List<Village>? records;

  VillageData({this.records});

  factory VillageData.fromJson(Map<String, dynamic> json) {
    return VillageData(
      records: (json['Records'] as List<dynamic>?)
          ?.map((e) => Village.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'Records': records?.map((e) => e.toJson()).toList(),
  };
}

class Village {
  String? stateCode;
  String? districtCode;
  String? healthBlockCode;
  String? healthFacilityCode;
  String? healthSubCentreCode;
  String? villageCode;
  String? villagePopulation;
  String? eligibleCouples;
  String? estimatedPW;
  String? estimatedInfant;
  String? phcLL;
  String? phcMob;
  String? fruName;
  String? fruLL;
  String? fruMob;
  String? transportLL;
  String? transportMob;
  String? createdBy;
  String? financialYr;
  String? createdOn;
  String? updatedBy;
  String? updatedOn;
  String? phcName;
  String? phcAddress;
  String? fruAddress;
  String? anmCount;
  String? ashaCount;
  String? awwCount;
  String? mpwCount;

  Village({
    this.stateCode,
    this.districtCode,
    this.healthBlockCode,
    this.healthFacilityCode,
    this.healthSubCentreCode,
    this.villageCode,
    this.villagePopulation,
    this.eligibleCouples,
    this.estimatedPW,
    this.estimatedInfant,
    this.phcLL,
    this.phcMob,
    this.fruName,
    this.fruLL,
    this.fruMob,
    this.transportLL,
    this.transportMob,
    this.createdBy,
    this.financialYr,
    this.createdOn,
    this.updatedBy,
    this.updatedOn,
    this.phcName,
    this.phcAddress,
    this.fruAddress,
    this.anmCount,
    this.ashaCount,
    this.awwCount,
    this.mpwCount,
  });

  factory Village.fromJson(Map<String, dynamic> json) {
    return Village(
      stateCode: asString(json['State_code']),
      districtCode: asString(json['District_code']),
      healthBlockCode: asString(json['HealthBlock_code']),
      healthFacilityCode: asString(json['HealthFacility_code']),
      healthSubCentreCode: asString(json['HealthSubCentre_code']),
      villageCode: asString(json['Village_code']),
      villagePopulation: asString(json['Village_Population']),
      eligibleCouples: asString(json['Eligible_Couples']),
      estimatedPW: asString(json['Estimated_PW']),
      estimatedInfant: asString(json['Estimated_Infant']),
      phcLL: asString(json['PHC_LL']),
      phcMob: asString(json['PHC_Mob']),
      fruName: asString(json['FRU_Name']),
      fruLL: asString(json['FRU_LL']),
      fruMob: asString(json['FRU_Mob']),
      transportLL: asString(json['Trsprt_LL']),
      transportMob: asString(json['Trsprt_Mob']),
      createdBy: asString(json['Created_By']),
      financialYr: asString(json['Financial_Yr']),
      createdOn: asString(json['Created_On']),
      updatedBy: asString(json['Updated_By']),
      updatedOn: asString(json['Updated_On']),
      phcName: asString(json['PHC_Name']),
      phcAddress: asString(json['PHC_Address']),
      fruAddress: asString(json['FRU_Address']),
      anmCount: asString(json['anmCount']),
      ashaCount: asString(json['ashaCount']),
      awwCount: asString(json['awwCount']),
      mpwCount: asString(json['mpwCount']),
    );
  }

  Map<String, dynamic> toJson() => {
    'State_code': stateCode,
    'District_code': districtCode,
    'HealthBlock_code': healthBlockCode,
    'HealthFacility_code': healthFacilityCode,
    'HealthSubCentre_code': healthSubCentreCode,
    'Village_code': villageCode,
    'Village_Population': villagePopulation,
    'Eligible_Couples': eligibleCouples,
    'Estimated_PW': estimatedPW,
    'Estimated_Infant': estimatedInfant,
    'PHC_LL': phcLL,
    'PHC_Mob': phcMob,
    'FRU_Name': fruName,
    'FRU_LL': fruLL,
    'FRU_Mob': fruMob,
    'Trsprt_LL': transportLL,
    'Trsprt_Mob': transportMob,
    'Created_By': createdBy,
    'Financial_Yr': financialYr,
    'Created_On': createdOn,
    'Updated_By': updatedBy,
    'Updated_On': updatedOn,
    'PHC_Name': phcName,
    'PHC_Address': phcAddress,
    'FRU_Address': fruAddress,
    'anmCount': anmCount,
    'ashaCount': ashaCount,
    'awwCount': awwCount,
    'mpwCount': mpwCount,
  };
}
