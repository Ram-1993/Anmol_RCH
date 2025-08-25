// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
//
// import '../utils/app_utils.dart';
// import '../utils/request_type.dart';
// import 'dio_client.dart';
//
// class ApiService {
//   final Ref ref;
//
//   ApiService(this.ref);
//
//   Future<Response> postRequest(String endpoints, RequestType type, Map<String, dynamic> params) async {
//     final client = DioClient(ref, type); // create Dio with correct RequestType
//
//       final token = await AppUtils.getBearerToken();
//
//     client.dio.options.headers = {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//         'Connection': 'close',
//       };
//
//
//     return await client.dio.post(
//       endpoints,
//       data: params,
//       options: Options(
//         contentType: Headers.jsonContentType,
//         sendTimeout: const Duration(seconds: 60),
//         receiveTimeout: const Duration(seconds: 60),
//       ),
//     );
//   }
//
//   Future<Response> getRequest(
//     RequestType type,
//     String endpoint, {
//     Map<String, dynamic>? queryParams,
//   }) async {
//     final client = DioClient(ref, type);
//     return await client.dio.get(endpoint, queryParameters: queryParams);
//   }
// }
//
//
