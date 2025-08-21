import 'package:json_annotation/json_annotation.dart';

part 'get_village_details_pojo.g.dart';

@JsonSerializable()
class GetVillageDetailsPojo {
  @JsonKey(name: 'anm_id')
  final String anmId;

  @JsonKey(name: 'state_id')
  final String stateId;

  @JsonKey(name: 'time_stamp')
  final String timeStamp;

  GetVillageDetailsPojo({
    required this.anmId,
    required this.stateId,
    required this.timeStamp,
  });

  factory GetVillageDetailsPojo.fromJson(Map<String, dynamic> json) =>
      _$GetVillageDetailsPojoFromJson(json);

  Map<String, dynamic> toJson() => _$GetVillageDetailsPojoToJson(this);
}
