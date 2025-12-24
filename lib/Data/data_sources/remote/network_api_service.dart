// import 'dart:async';
// import 'package:flutter/foundation.dart';
// import 'dart:io';
// import '../../../Utils/Extensions/Helper/get_storage._helper.dart';
// import 'api_constant.dart';
// import 'api_error_handling.dart';
// import 'api_exception.dart';
// import 'base_api_service.dart';
// import 'package:dio/dio.dart';

// class NetworkApiService implements BaseApiServices {
//   late Dio dio;
//   late BaseOptions baseOptions;

//   NetworkApiService() {
//     baseOptions = BaseOptions(
//       baseUrl: ApiConstants.mainUrl,
//     );
//     dio = Dio(baseOptions);
//   }

//   @override
//   Future GetResponse(
//       {required String url,
//         bool isTokenRequired = true,
//         Map<String, dynamic>? data,
//         Map<String, dynamic>? queryParameter}) async {
//     try {
//       var token;
//       if (isTokenRequired) {
//         token = await getToken();
//         debugPrint("GetResponseToken ==> $token");
//       }
//       var response = await dio
//           .get(
//         url,
//         data: data,
//         queryParameters: queryParameter,
//         options: Options(
//           headers: {"Authorization": "Bearer $token"},
//         ),
//       )
//           .timeout(const Duration(seconds: 20));
//       debugPrint("==================API RESPONSE==================");
//       debugPrint(response.statusCode.toString());
//       debugPrint(response.data.toString());
//       return response.data;
//     } on SocketException {
//       throw NoInternetException('No Internet Connection');
//     } on TimeoutException {
//       throw NoInternetException('Network Request time out');
//     } on DioException catch (e) {
//       errorHandling(e);
//     }
//   }

//   // Future GetResponse(
//   //     {required String url,
//   //       bool isTokenRequired = true,
//   //       Map<String, dynamic>? data,
//   //       Map<String, dynamic>? queryParameter}) async {
//   //   try {
//   //     var token;
//   //     if (isTokenRequired) {
//   //       token = await getToken();
//   //       debugPrint("GetResponseToken ==> $token");
//   //     }
//   //     debugPrint("Request URL: ${baseOptions.baseUrl}$url");
//   //     debugPrint("Query Parameters: $queryParameter");
//   //     var response = await dio
//   //         .get(
//   //       url,
//   //       data: data,
//   //       queryParameters: queryParameter,
//   //       options: Options(
//   //         headers: {"Authorization": "Bearer $token"},
//   //       ),
//   //     )
//   //         .timeout(const Duration(seconds: 20));
//   //     debugPrint("==================API RESPONSE==================");
//   //     debugPrint("Status Code: ${response.statusCode}");
//   //     debugPrint("Response Data: ${response.data}");
//   //     return response.data;
//   //   } on SocketException {
//   //     debugPrint("❌ SocketException: No Internet Connection");
//   //     return {"success": false, "message": "No Internet Connection"};
//   //   } on TimeoutException {
//   //     debugPrint("❌ TimeoutException: Network Request time out");
//   //     return {"success": false, "message": "Network Request time out"};
//   //   } on DioException catch (e) {
//   //     debugPrint("❌ DioException: ${e.message}");
//   //     debugPrint("Response Data: ${e.response?.data}");
//   //     debugPrint("Status Code: ${e.response?.statusCode}");
//   //     return e.response?.data ?? {"success": false, "message": "Unknown error"};
//   //   }
//   // }

//   @override
//   Future PostResponse(
//       {required String url,
//         required Map<String, dynamic> data,
//         bool isTokenRequired = true}) async {
//     try {
//       var token;
//       if (isTokenRequired) {
//         token = await getToken();
//         debugPrint("user token: $token");
//       }
//       print('$url');

//       var response = await dio
//           .post(
//         url,
//         data: data,
//         options: Options(
//           headers: {"Authorization": "Bearer $token"},
//         ),
//       )
//           .timeout(const Duration(seconds: 20));
//       print('$url');

//       // print('$response');
//       return response.data;
//     } on SocketException {
//       throw NoInternetException('No Internet Connection');
//     } on TimeoutException {
//       throw NoInternetException('Network Request time out');
//     } on DioException catch (e) {
//       errorHandling(e);
//     }
//   }

//   @override
//   Future PostFormResponse(
//       {required String url,
//         required FormData data,
//         bool isTokenRequired = true}) async {
//     try {
//       var token;
//       if (isTokenRequired) {
//         token = await getToken();
//       }

//       var response = await dio
//           .post(
//         url,
//         data: data,
//         options: Options(
//           headers: {"Authorization": "Bearer $token"},
//         ),
//       )
//           .timeout(const Duration(seconds: 20));
//       print("***${response.statusCode}***");
//       print("***${response.data}***");
//       return response.data;
//     } on SocketException {
//       throw NoInternetException('No Internet Connection');
//     } on TimeoutException {
//       throw NoInternetException('Network Request time out');
//     } on DioException catch (e) {
//       errorHandling(e);
//     }
//   }

//   @override
//   Future PutResponse(
//       {required String url,
//         required dynamic data,
//         bool isTokenRequired = true}) async {
//     try {
//       var token;
//       if (isTokenRequired) {
//         token = await getToken();
//       }
//       // debugPrint("user token: $token");
//       // debugPrint("==================API REQUEST==================");
//       // debugPrint("Request URL: ${baseOptions.baseUrl + url}");
//       var response = await dio
//           .put(
//         url,
//         data: data,
//         options: Options(
//           headers: {"Authorization": "Bearer $token"},
//         ),
//       )
//           .timeout(const Duration(seconds: 20));
//       return response.data;
//     } on SocketException {
//       throw NoInternetException('No Internet Connection');
//     } on TimeoutException {
//       throw NoInternetException('Network Request time out');
//     } on DioException catch (e) {
//       errorHandling(e);
//     }
//   }

// }
