class SetPwRegReqModel {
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
  String? registerSrno;
  String? pwName;
  String? husbandName;
  String? address;
  String? registrationDate;
  String? mobileNo;
  String? mobileRelatesTo;
  int? religionCode;
  int? caste;
  String? bplApl;
  String? dateOfBirth;
  int? age;
  String? weight;
  int? anmId;
  int? ashaId;
  int? caseNo;
  String? ipAddress;
  int? createdBy;
  String? jsyBeneficiary;
  int? deleteMother;
  String? jsyPaymentReceived;
  String? mobileId;
  int? sourceId;
  String? pvtg; // is_PVTG

  SetPwRegReqModel({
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
    this.registerSrno,
    this.pwName,
    this.husbandName,
    this.address,
    this.registrationDate,
    this.mobileNo,
    this.mobileRelatesTo,
    this.religionCode,
    this.caste,
    this.bplApl,
    this.dateOfBirth,
    this.age,
    this.weight,
    this.anmId,
    this.ashaId,
    this.caseNo,
    this.ipAddress,
    this.createdBy,
    this.jsyBeneficiary,
    this.deleteMother,
    this.jsyPaymentReceived,
    this.mobileId,
    this.sourceId,
    this.pvtg,
  });

  factory SetPwRegReqModel.fromJson(Map<String, dynamic> json) {
    return SetPwRegReqModel(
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
      registerSrno: json['register_srno'],
      pwName: json['pw_name'],
      husbandName: json['husband_name'],
      address: json['address'],
      registrationDate: json['registration_date'],
      mobileNo: json['mobile_no'],
      mobileRelatesTo: json['mobile_relates_to'],
      religionCode: json['religion_code'],
      caste: json['caste'],
      bplApl: json['bpl_apl'],
      dateOfBirth: json['date_of_birth'],
      age: json['age'],
      weight: json['weight'],
      anmId: json['anm_id'],
      ashaId: json['asha_id'],
      caseNo: json['case_no'],
      ipAddress: json['ip_address'],
      createdBy: json['created_by'],
      jsyBeneficiary: json['jsy_beneficiary'],
      deleteMother: json['delete_mother'],
      jsyPaymentReceived: json['jsy_payment_received'],
      mobileId: json['mobile_id'],
      sourceId: json['sourceid'],
      pvtg: json['is_PVTG'], // SerializedName handled here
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
      'register_srno': registerSrno,
      'pw_name': pwName,
      'husband_name': husbandName,
      'address': address,
      'registration_date': registrationDate,
      'mobile_no': mobileNo,
      'mobile_relates_to': mobileRelatesTo,
      'religion_code': religionCode,
      'caste': caste,
      'bpl_apl': bplApl,
      'date_of_birth': dateOfBirth,
      'age': age,
      'weight': weight,
      'anm_id': anmId,
      'asha_id': ashaId,
      'case_no': caseNo,
      'ip_address': ipAddress,
      'created_by': createdBy,
      'jsy_beneficiary': jsyBeneficiary,
      'delete_mother': deleteMother,
      'jsy_payment_received': jsyPaymentReceived,
      'mobile_id': mobileId,
      'sourceid': sourceId,
      'is_PVTG': pvtg,
    };
  }
}
