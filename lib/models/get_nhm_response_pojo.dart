import 'package:json_annotation/json_annotation.dart';

part 'get_nhm_response_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class GetNhmResponsePojo {
  final bool status;

  @JsonKey(name: 'status_code')
  final String statusCode;

  final String message;

  final List<NhmDetail> data;

  GetNhmResponsePojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetNhmResponsePojo.fromJson(Map<String, dynamic> json) =>
      _$GetNhmResponsePojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetNhmResponsePojoToJson(this);
}

@JsonSerializable()
class NhmDetail {
  @JsonKey(name: 'State_Code')
  final int stateCode;

  final String StateName;

  @JsonKey(name: 'District_Code')
  final int districtCode;

  @JsonKey(name: 'DIST_NAME_ENG')
  final String districtNameEng;

  final int District_MDDSCode;

  final String Rural_Urban;

  final int HealthBlock_Code;
  final String Block_Name_E;
  final int HealthFacility_Type;
  final int HealthFacilty_Code;
  final String PHC_NAME;
  final String Taluka_Code;
  final String Taluka_Name;
  final int HealthSubFacility_Code;
  final String SUBPHC_NAME_E;
  final int Village_Code;
  final String Village_Name;
  final String Name;
  final String Contact_No;
  final int Aadhaar_No;
  final int HealthSubFacilityMapped;
  final String TotalVillageMapped;
  final int type_id;
  final String? HPRID;
  final String Gender;

  NhmDetail({
    required this.stateCode,
    required this.StateName,
    required this.districtCode,
    required this.districtNameEng,
    required this.District_MDDSCode,
    required this.Rural_Urban,
    required this.HealthBlock_Code,
    required this.Block_Name_E,
    required this.HealthFacility_Type,
    required this.HealthFacilty_Code,
    required this.PHC_NAME,
    required this.Taluka_Code,
    required this.Taluka_Name,
    required this.HealthSubFacility_Code,
    required this.SUBPHC_NAME_E,
    required this.Village_Code,
    required this.Village_Name,
    required this.Name,
    required this.Contact_No,
    required this.Aadhaar_No,
    required this.HealthSubFacilityMapped,
    required this.TotalVillageMapped,
    required this.type_id,
    this.HPRID,
    required this.Gender,
  });

  factory NhmDetail.fromJson(Map<String, dynamic> json) =>
      _$NhmDetailFromJson(json);

  Map<String, dynamic> toJson() => _$NhmDetailToJson(this);
}
