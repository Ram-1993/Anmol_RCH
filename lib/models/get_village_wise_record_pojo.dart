import 'dart:convert';

class GetVillageWiseRecordPojo {
  final String? anmId;
  final String? stateCode;
  final String? districtCode;
  final String? healthBlockCode;
  final String? healthFacilityCode;
  final String? healthSubfacilityCode;
  final String? villageCode;

  GetVillageWiseRecordPojo({
    this.anmId,
    this.stateCode,
    this.districtCode,
    this.healthBlockCode,
    this.healthFacilityCode,
    this.healthSubfacilityCode,
    this.villageCode,
  });

  // From JSON
  factory GetVillageWiseRecordPojo.fromJson(Map<String, dynamic> json) {
    return GetVillageWiseRecordPojo(
      anmId: json['anm_id'] as String?,
      stateCode: json['state_code'] as String?,
      districtCode: json['district_code'] as String?,
      healthBlockCode: json['health_block_code'] as String?,
      healthFacilityCode: json['health_facilty_code'] as String?,
      healthSubfacilityCode: json['health_subfacility_code'] as String?,
      villageCode: json['village_code'] as String?,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'anm_id': anmId,
      'state_code': stateCode,
      'district_code': districtCode,
      'health_block_code': healthBlockCode,
      'health_facilty_code': healthFacilityCode,
      'health_subfacility_code': healthSubfacilityCode,
      'village_code': villageCode,
    };
  }

  // Optional: for easy printing
  @override
  String toString() => jsonEncode(toJson());
}
