import 'package:json_annotation/json_annotation.dart';

part 'get_urban_village_details_pojo.g.dart';

@JsonSerializable()
class GetUrbanVillageDetailsPojo {
  @JsonKey(name: 'anm_id')
  final String anmId;

  @JsonKey(name: 'state_code')
  final String stateId;

  GetUrbanVillageDetailsPojo({
    required this.anmId,
    required this.stateId,
  });

  factory GetUrbanVillageDetailsPojo.fromJson(Map<String, dynamic> json) =>
      _$GetUrbanVillageDetailsPojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetUrbanVillageDetailsPojoToJson(this);
}
