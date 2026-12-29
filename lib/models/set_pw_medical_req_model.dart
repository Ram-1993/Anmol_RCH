class SetPwMedicalReqModel {
  int? stateCode;
  int? districtCode;
  String? ruralUrban;
  int? healthBlockCode;
  String? talukaCode;
  int? healthFacilityType;
  int? healthFacilityCode;
  int? healthSubFacilityCode;
  int? villageCode;
  String? financialYr;
  int? financialYear;
  String? registrationNo;
  String? lmpDate;
  String? reg12weeks;
  String? eddDate;
  String? bloodGroup;
  String? pastIllness;
  String? otherPastIllness;
  String? pastIllnessLength;
  int? noOfPregnancy;
  String? lastPregComplication;
  String? otherLastComplication;
  String? lastPregComplicationLength;
  String? outcomeLastPreg;
  String? l2lPregComplication;
  String? otherL2lComplication;
  String? l2lPregComplicationLength;
  int? outcomeL2lPreg;
  String? placeName;
  String? vdrlTest;
  String? vdrlDate;
  String? vdrlResult;
  String? hivTest;
  String? hivDate;
  String? hivResult;
  int? anmId;
  int? ashaId;
  int? caseNo;
  String? ipAddress;
  int? createdBy;
  String? mobileId;
  String? expectedDeliveryPlace;
  String? deliveryLocation;
  String? bloodGroupTest;
  String? hbsAgTest;
  String? hbsAgDate;
  String? hbsAgResult;

  SetPwMedicalReqModel({
    this.stateCode,
    this.districtCode,
    this.ruralUrban,
    this.healthBlockCode,
    this.talukaCode,
    this.healthFacilityType,
    this.healthFacilityCode,
    this.healthSubFacilityCode,
    this.villageCode,
    this.financialYr,
    this.financialYear,
    this.registrationNo,
    this.lmpDate,
    this.reg12weeks,
    this.eddDate,
    this.bloodGroup,
    this.pastIllness,
    this.otherPastIllness,
    this.pastIllnessLength,
    this.noOfPregnancy,
    this.lastPregComplication,
    this.otherLastComplication,
    this.lastPregComplicationLength,
    this.outcomeLastPreg,
    this.l2lPregComplication,
    this.otherL2lComplication,
    this.l2lPregComplicationLength,
    this.outcomeL2lPreg,
    this.placeName,
    this.vdrlTest,
    this.vdrlDate,
    this.vdrlResult,
    this.hivTest,
    this.hivDate,
    this.hivResult,
    this.anmId,
    this.ashaId,
    this.caseNo,
    this.ipAddress,
    this.createdBy,
    this.mobileId,
    this.expectedDeliveryPlace,
    this.deliveryLocation,
    this.bloodGroupTest,
    this.hbsAgTest,
    this.hbsAgDate,
    this.hbsAgResult,
  });

  factory SetPwMedicalReqModel.fromJson(Map<String, dynamic> json) {
    return SetPwMedicalReqModel(
      stateCode: json['state_code'],
      districtCode: json['district_code'],
      ruralUrban: json['rural_urban'],
      healthBlockCode: json['health_block_code'],
      talukaCode: json['taluka_code'],
      healthFacilityType: json['health_facility_type'],
      healthFacilityCode: json['health_facility_code'],
      healthSubFacilityCode: json['health_sub_facility_code'],
      villageCode: json['village_code'],
      financialYr: json['financial_yr'],
      financialYear: json['financial_year'],
      registrationNo: json['registration_no'],
      lmpDate: json['lmp_date'],
      reg12weeks: json['reg_12weeks'],
      eddDate: json['edd_date'],
      bloodGroup: json['blood_group'],
      pastIllness: json['past_illness'],
      otherPastIllness: json['other_past_illness'],
      pastIllnessLength: json['past_illness_length'],
      noOfPregnancy: json['no_of_pregnancy'],
      lastPregComplication: json['last_preg_complication'],
      otherLastComplication: json['other_last_complication'],
      lastPregComplicationLength:
      json['last_preg_complication_length'],
      outcomeLastPreg: json['outcome_last_preg'],
      l2lPregComplication: json['l2l_preg_complication'],
      otherL2lComplication: json['other_l2l_complication'],
      l2lPregComplicationLength:
      json['l2l_preg_complication_length'],
      outcomeL2lPreg: json['outcome_l2l_preg'],
      placeName: json['place_name'],
      vdrlTest: json['vdrl_test'],
      vdrlDate: json['vdrl_date'],
      vdrlResult: json['vdrl_result'],
      hivTest: json['hiv_test'],
      hivDate: json['hiv_date'],
      hivResult: json['hiv_result'],
      anmId: json['anm_id'],
      ashaId: json['asha_id'],
      caseNo: json['case_no'],
      ipAddress: json['ip_address'],
      createdBy: json['created_by'],
      mobileId: json['mobile_id'],
      expectedDeliveryPlace:
      json['expected_delivery_place'],
      deliveryLocation: json['delivery_location'],
      bloodGroupTest: json['blood_group_test'],
      hbsAgTest: json['hbsag_test'],   // SerializedName handled
      hbsAgDate: json['hbsag_date'],
      hbsAgResult: json['hbsag_result'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'state_code': stateCode,
      'district_code': districtCode,
      'rural_urban': ruralUrban,
      'health_block_code': healthBlockCode,
      'taluka_code': talukaCode,
      'health_facility_type': healthFacilityType,
      'health_facility_code': healthFacilityCode,
      'health_sub_facility_code': healthSubFacilityCode,
      'village_code': villageCode,
      'financial_yr': financialYr,
      'financial_year': financialYear,
      'registration_no': registrationNo,
      'lmp_date': lmpDate,
      'reg_12weeks': reg12weeks,
      'edd_date': eddDate,
      'blood_group': bloodGroup,
      'past_illness': pastIllness,
      'other_past_illness': otherPastIllness,
      'past_illness_length': pastIllnessLength,
      'no_of_pregnancy': noOfPregnancy,
      'last_preg_complication': lastPregComplication,
      'other_last_complication': otherLastComplication,
      'last_preg_complication_length':
      lastPregComplicationLength,
      'outcome_last_preg': outcomeLastPreg,
      'l2l_preg_complication': l2lPregComplication,
      'other_l2l_complication': otherL2lComplication,
      'l2l_preg_complication_length':
      l2lPregComplicationLength,
      'outcome_l2l_preg': outcomeL2lPreg,
      'place_name': placeName,
      'vdrl_test': vdrlTest,
      'vdrl_date': vdrlDate,
      'vdrl_result': vdrlResult,
      'hiv_test': hivTest,
      'hiv_date': hivDate,
      'hiv_result': hivResult,
      'anm_id': anmId,
      'asha_id': ashaId,
      'case_no': caseNo,
      'ip_address': ipAddress,
      'created_by': createdBy,
      'mobile_id': mobileId,
      'expected_delivery_place': expectedDeliveryPlace,
      'delivery_location': deliveryLocation,
      'blood_group_test': bloodGroupTest,
      'hbsag_test': hbsAgTest,
      'hbsag_date': hbsAgDate,
      'hbsag_result': hbsAgResult,
    };
  }
}
