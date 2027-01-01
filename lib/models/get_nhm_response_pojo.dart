import 'package:json_annotation/json_annotation.dart';

part 'get_nhm_response_pojo.g.dart';

/// ------------------------------------------------------------
/// Safe JSON converters
/// ------------------------------------------------------------

String _toStringValue(dynamic value) {
  if (value == null) return '';
  return value.toString();
}

String? _toNullableString(dynamic value) {
  if (value == null) return null;

  final valueString = value.toString();

  if (valueString.isEmpty || valueString == 'null') {
    return null;
  }

  return valueString;
}

int _toIntValue(dynamic value) {
  if (value == null) return 0;

  if (value is int) {
    return value;
  }

  if (value is num) {
    return value.toInt();
  }

  final valueString = value.toString().trim();

  if (valueString.isEmpty) {
    return 0;
  }

  return int.tryParse(valueString) ?? 0;
}

bool _toBoolValue(dynamic value) {
  if (value == null) return false;

  if (value is bool) {
    return value;
  }

  if (value is num) {
    return value != 0;
  }

  final valueString = value.toString().trim().toLowerCase();

  return valueString == 'true' ||
      valueString == '1' ||
      valueString == 'yes';
}

/// ============================================================
/// GET NHM RESPONSE
/// ============================================================

@JsonSerializable()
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

  factory GetNhmResponsePojo.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$GetNhmResponsePojoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetNhmResponsePojoToJson(this);
}

/// ============================================================
/// NHM DETAIL
/// ============================================================
///
/// IMPORTANT:
/// We manually parse this class because the NHM API can return
/// some fields as String in some responses and Number in others.
/// ============================================================

@JsonSerializable(createFactory: false)
class NhmDetail {
  @JsonKey(name: 'State_Code')
  final int stateCode;

  @JsonKey(name: 'StateName')
  final String StateName;

  @JsonKey(name: 'District_Code')
  final int districtCode;

  @JsonKey(name: 'DIST_NAME_ENG')
  final String districtNameEng;

  @JsonKey(name: 'District_MDDSCode')
  final int District_MDDSCode;

  @JsonKey(name: 'Rural_Urban')
  final String Rural_Urban;

  @JsonKey(name: 'HealthBlock_Code')
  final int HealthBlock_Code;

  @JsonKey(name: 'Block_Name_E')
  final String Block_Name_E;

  @JsonKey(name: 'HealthFacility_Type')
  final int HealthFacility_Type;

  @JsonKey(name: 'HealthFacilty_Code')
  final int HealthFacilty_Code;

  @JsonKey(name: 'PHC_NAME')
  final String PHC_NAME;

  @JsonKey(name: 'Taluka_Code')
  final String Taluka_Code;

  @JsonKey(name: 'Taluka_Name')
  final String Taluka_Name;

  @JsonKey(name: 'HealthSubFacility_Code')
  final int HealthSubFacility_Code;

  @JsonKey(name: 'SUBPHC_NAME_E')
  final String SUBPHC_NAME_E;

  @JsonKey(name: 'Village_Code')
  final int Village_Code;

  @JsonKey(name: 'Village_Name')
  final String Village_Name;

  @JsonKey(name: 'Name')
  final String Name;

  @JsonKey(name: 'Contact_No')
  final String Contact_No;

  @JsonKey(name: 'Aadhaar_No')
  final int Aadhaar_No;

  @JsonKey(name: 'HealthSubFacilityMapped')
  final int HealthSubFacilityMapped;

  @JsonKey(name: 'TotalVillageMapped')
  final String TotalVillageMapped;

  @JsonKey(name: 'type_id')
  final int type_id;

  @JsonKey(name: 'message')
  final String message;

  @JsonKey(name: 'HPRID')
  final String? HPRID;

  @JsonKey(name: 'Gender')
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
    required this.message,
    required this.HPRID,
    required this.Gender,
  });

  /// ==========================================================
  /// SAFE MANUAL FROM JSON
  /// ==========================================================

  factory NhmDetail.fromJson(
      Map<String, dynamic> json,
      ) {
    return NhmDetail(
      stateCode: _toIntValue(json['State_Code']),

      StateName: _toStringValue(
        json['StateName'],
      ),

      districtCode: _toIntValue(
        json['District_Code'],
      ),

      districtNameEng: _toStringValue(
        json['DIST_NAME_ENG'],
      ),

      District_MDDSCode: _toIntValue(
        json['District_MDDSCode'],
      ),

      Rural_Urban: _toStringValue(
        json['Rural_Urban'],
      ),

      HealthBlock_Code: _toIntValue(
        json['HealthBlock_Code'],
      ),

      Block_Name_E: _toStringValue(
        json['Block_Name_E'],
      ),

      HealthFacility_Type: _toIntValue(
        json['HealthFacility_Type'],
      ),

      HealthFacilty_Code: _toIntValue(
        json['HealthFacilty_Code'],
      ),

      PHC_NAME: _toStringValue(
        json['PHC_NAME'],
      ),

      Taluka_Code: _toStringValue(
        json['Taluka_Code'],
      ),

      Taluka_Name: _toStringValue(
        json['Taluka_Name'],
      ),

      HealthSubFacility_Code: _toIntValue(
        json['HealthSubFacility_Code'],
      ),

      SUBPHC_NAME_E: _toStringValue(
        json['SUBPHC_NAME_E'],
      ),

      Village_Code: _toIntValue(
        json['Village_Code'],
      ),

      Village_Name: _toStringValue(
        json['Village_Name'],
      ),

      Name: _toStringValue(
        json['Name'],
      ),

      Contact_No: _toStringValue(
        json['Contact_No'],
      ),

      Aadhaar_No: _toIntValue(
        json['Aadhaar_No'],
      ),

      HealthSubFacilityMapped: _toIntValue(
        json['HealthSubFacilityMapped'],
      ),

      TotalVillageMapped: _toStringValue(
        json['TotalVillageMapped'],
      ),

      type_id: _toIntValue(
        json['type_id'],
      ),

      message: _toStringValue(
        json['message'],
      ),

      HPRID: _toNullableString(
        json['HPRID'],
      ),

      Gender: _toStringValue(
        json['Gender'],
      ),
    );
  }

  Map<String, dynamic> toJson() =>
      _$NhmDetailToJson(this);
}