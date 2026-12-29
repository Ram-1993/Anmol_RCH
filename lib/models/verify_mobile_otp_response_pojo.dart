class VerifyMobileOtpResponsePojo {
  bool? status;
  String? statusCode;
  String? message;
  dynamic validation;
  Data? data;

  VerifyMobileOtpResponsePojo({
    this.status,
    this.statusCode,
    this.message,
    this.validation,
    this.data,
  });

  factory VerifyMobileOtpResponsePojo.fromJson(Map<String, dynamic> json) {
    return VerifyMobileOtpResponsePojo(
      status: json['status'],
      statusCode: json['status_code'],
      message: json['message'],
      validation: json['validation'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'status_code': statusCode,
      'message': message,
      'validation': validation,
      'data': data?.toJson(),
    };
  }

  @override
  String toString() {
    return 'VerifyMobileOtpResponsePojo{status: $status, statusCode: $statusCode, message: $message, validation: $validation, data: $data}';
  }
}

class Data {
  String? statusCode;
  dynamic mobileNo;
  dynamic otp;
  dynamic failedCount;
  String? message;

  Data({
    this.statusCode,
    this.mobileNo,
    this.otp,
    this.failedCount,
    this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      statusCode: json['status_code'],
      mobileNo: json['mobile_no'],
      otp: json['otp'],
      failedCount: json['failed_count'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status_code': statusCode,
      'mobile_no': mobileNo,
      'otp': otp,
      'failed_count': failedCount,
      'message': message,
    };
  }

  @override
  String toString() {
    return 'Data{statusCode: $statusCode, mobileNo: $mobileNo, otp: $otp, failedCount: $failedCount, message: $message}';
  }
}

