import 'package:json_annotation/json_annotation.dart';

part 'get_master_block_res_pojo.g.dart';

@JsonSerializable()
class GetMasterBlockResPojo {
  final bool status;
  @JsonKey(name: 'status_code')
  final String statusCode;
  final String message;
  final List<Block> data;

  GetMasterBlockResPojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetMasterBlockResPojo.fromJson(Map<String, dynamic> json) =>
      _$GetMasterBlockResPojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetMasterBlockResPojoToJson(this);
}

@JsonSerializable()
class Block {
  @JsonKey(name: 'health_block_id')
  final int healthBlockId;
  @JsonKey(name: 'health_block_name')
  final String healthBlockName;
  @JsonKey(name: 'district_id')
  final int districtId;
  @JsonKey(name: 'taluka_id')
  final String talukaId;
  @JsonKey(name: 'mdds_code')
  final int? mddsCode; // nullable (your JSON has null sometimes)

  Block({
    required this.healthBlockId,
    required this.healthBlockName,
    required this.districtId,
    required this.talukaId,
    this.mddsCode,
  });

  factory Block.fromJson(Map<String, dynamic> json) => _$BlockFromJson(json);

  Map<String, dynamic> toJson() => _$BlockToJson(this);
}
