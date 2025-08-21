class GenerateMobileOtpRequestPojo {
  String? mobileNo;
  int? userId;
  int? otpPurposeId;
  String? typeOfOtp;
  String? sessionTrackId;
  String? ipAddress;

  GenerateMobileOtpRequestPojo({
    this.mobileNo,
    this.userId,
    this.otpPurposeId,
    this.typeOfOtp,
    this.sessionTrackId,
    this.ipAddress,
  });

  factory GenerateMobileOtpRequestPojo.fromJson(Map<String, dynamic> json) {
    return GenerateMobileOtpRequestPojo(
      mobileNo: json['mobile_no'],
      userId: json['user_id'],
      otpPurposeId: json['otp_purpose_id'],
      typeOfOtp: json['type_of_otp'],
      sessionTrackId: json['session_track_id'],
      ipAddress: json['ip_address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mobile_no': mobileNo,
      'user_id': userId,
      'otp_purpose_id': otpPurposeId,
      'type_of_otp': typeOfOtp,
      'session_track_id': sessionTrackId,
      'ip_address': ipAddress,
    };
  }
}
