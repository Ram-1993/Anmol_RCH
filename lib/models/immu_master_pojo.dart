import 'package:json_annotation/json_annotation.dart';

part 'immu_master_pojo.g.dart';

@JsonSerializable(explicitToJson: true)
class ImmuMasterPojo {
  final bool status;
  @JsonKey(name: 'status_code')
  final String statusCode;
  final String message;

  @JsonKey(name: 'data')
  final List<Immunization> immunizations;

  ImmuMasterPojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.immunizations,
  });

  factory ImmuMasterPojo.fromJson(Map<String, dynamic> json) =>
      _$ImmuMasterPojoFromJson(json);

  Map<String, dynamic> toJson() => _$ImmuMasterPojoToJson(this);
}

@JsonSerializable()
class Immunization {
  @JsonKey(name: 'immu_code')
  final int immuCode;
  @JsonKey(name: 'immu_name')
  final String immuName;
  @JsonKey(name: 'immu_order')
  final int immuOrder;
  final int flag;

  Immunization({
    required this.immuCode,
    required this.immuName,
    required this.immuOrder,
    required this.flag,
  });

  factory Immunization.fromJson(Map<String, dynamic> json) =>
      _$ImmunizationFromJson(json);

  Map<String, dynamic> toJson() => _$ImmunizationToJson(this);
}
