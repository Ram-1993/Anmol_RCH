class VerifyMobileOtpRequestPojo {
  String mobileNo;
  int userId;
  String otpCode;

  VerifyMobileOtpRequestPojo({
    required this.mobileNo,
    required this.userId,
    required this.otpCode,
  });

  factory VerifyMobileOtpRequestPojo.fromJson(Map<String, dynamic> json) {
    return VerifyMobileOtpRequestPojo(
      mobileNo: json['mobile_no'],
      userId: json['user_id'],
      otpCode: json['otp_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mobile_no': mobileNo,
      'user_id': userId,
      'otp_code': otpCode,
    };
  }
}
