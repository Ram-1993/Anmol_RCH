class GetAnmAuthReqPojo {
  final String stateCode;
  final String contactNo;
  final String anmId;

  GetAnmAuthReqPojo({
    required this.stateCode,
    required this.contactNo,
    required this.anmId,
  });

  factory GetAnmAuthReqPojo.fromJson(Map<String, dynamic> json) {
    return GetAnmAuthReqPojo(
      stateCode: json['StateCode'] as String,
      contactNo: json['ContactNo'] as String,
      anmId: json['AnmId'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'StateCode': stateCode,
    'ContactNo': contactNo,
    'AnmId': anmId,
  };
}
