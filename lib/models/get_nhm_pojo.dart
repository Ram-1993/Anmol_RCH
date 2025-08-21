import '../abstract/sync_request.dart';

class GetNHMPojo implements SyncRequest{
  final String? anmId;
  final String? stateCode;
  final String? timeStamp;

  GetNHMPojo({
    this.anmId,
    this.stateCode,
    this.timeStamp,
  });

  factory GetNHMPojo.fromJson(Map<String, dynamic> json) {
    return GetNHMPojo(
      anmId: json['anm_id'] as String?,
      stateCode: json['state_code'] as String?,
      timeStamp: json['time_stamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'anm_id': anmId,
      'state_code': stateCode,
      'time_stamp': timeStamp,
    };
  }

  @override
  Map<String, dynamic> toMap() => {
    "anmId": anmId,
    "stateCode": stateCode,
  }..removeWhere((k, v) => v == null);
}
