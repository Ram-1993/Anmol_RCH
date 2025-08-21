class GetAnmAuthResPojo {
  final bool status;
  final String statusCode;
  final String message;
  final List<AnmData> data;

  GetAnmAuthResPojo({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetAnmAuthResPojo.fromJson(Map<String, dynamic> json) {
    return GetAnmAuthResPojo(
      status: json['status'] ?? false,
      statusCode: json['status_code'] ?? '',
      message: json['message'] ?? '',
      data: (json['data'] as List)
          .map((item) => AnmData.fromJson(item))
          .toList(),
    );
  }
}


class AnmData {
  final int status;

  AnmData({required this.status});

  factory AnmData.fromJson(Map<String, dynamic> json) {
    return AnmData(
      status: int.tryParse(json['Status'].toString()) ?? 0,
    );
  }
}


