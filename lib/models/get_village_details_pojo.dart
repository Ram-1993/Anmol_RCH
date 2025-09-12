import 'package:json_annotation/json_annotation.dart';

import '../utils/safe_convert.dart';

part 'get_village_details_pojo.g.dart';

@JsonSerializable()
class GetVillageDetailsPojoRequest {
  @JsonKey(name: 'anm_id')
  final String anmId;

  @JsonKey(name: 'state_id')
  final String stateId;

  @JsonKey(name: 'time_stamp')
  final String timeStamp;

  GetVillageDetailsPojoRequest({
    required this.anmId,
    required this.stateId,
    required this.timeStamp,
  });

  factory GetVillageDetailsPojoRequest.fromJson(Map<String, dynamic> json) {
    return GetVillageDetailsPojoRequest(
      anmId: asString(json['anm_id']),
      stateId: asString(json['state_id']),
      timeStamp: asString(json['time_stamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'anm_id': anmId, 'state_id': stateId, 'timeStamp': timeStamp};
  }

  @override
  String toString() {
    return 'GetVillageDetailsPojo{anmId: $anmId, stateId: $stateId, timeStamp: $timeStamp}';
  }
}
