
class LogoutRequestModel {
  final String healthproviderid;
  final String healthprovidertype;
  final String mobileNo;
  final String stateCode;
  final String districtCode;
  final String talukaCode;
  final String healthBlockCode;
  final String healthFacilityCode;
  final String healthSubFacilityCode;
  final String villageCode;
  final String imeiCode;
  final String macAddress;
  final String ipAddress;
  final String appVersion;
  final String loginDate;
  final String logoutDate;
  final String apkVersionUpdateDate;

  LogoutRequestModel({
    required this.healthproviderid,
    required this.healthprovidertype,
    required this.mobileNo,
    required this.stateCode,
    required this.districtCode,
    required this.talukaCode,
    required this.healthBlockCode,
    required this.healthFacilityCode,
    required this.healthSubFacilityCode,
    required this.villageCode,
    required this.imeiCode,
    required this.macAddress,
    required this.ipAddress,
    required this.appVersion,
    required this.loginDate,
    required this.logoutDate,
    required this.apkVersionUpdateDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'health_provider_id': healthproviderid,
      'health_provider_type': healthprovidertype,
      'mobile_no': mobileNo,
      'state_code': stateCode,
      'district_code': districtCode,
      'taluka_code': talukaCode,
      'health_block_code': healthBlockCode,
      'health_facility_code': healthFacilityCode,
      'health_subfacility_code': healthSubFacilityCode,
      'village_code': villageCode,
      'imei_code': imeiCode,
      'mac_address': macAddress,
      'ip_address': ipAddress,
      'apk_version': appVersion,
      'logindate': loginDate,
      'logoutdate': logoutDate,
      'apk_version_update_date': apkVersionUpdateDate,
    };
  }
}
