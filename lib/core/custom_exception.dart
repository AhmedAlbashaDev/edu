// import 'package:dio/dio.dart';

class CustomException implements Exception {
  final String? errorMessage;
  final int? errorStatusCode;
  final String? errorType;

  CustomException({this.errorMessage, this.errorStatusCode, this.errorType});

  // factory CustomException.from(Object error) {
  //   // if (error is DioException) {
  //   //   final response = error.response;
  //   //   final statusCode = response?.statusCode;
  //   //   final message =
  //   //   response?.data is Map ? response?.data['message']?.toString() : error.message;
  //   //
  //   //   return CustomException(
  //   //     errorMessage: message ?? 'Unexpected Dio error',
  //   //     errorStatusCode: statusCode,
  //   //     errorType: error.type.toString(), // e.g. connectionTimeout, badResponse
  //   //   );
  //   // } else {
  //   //   return CustomException(
  //   //     errorMessage: error.toString(),
  //   //     errorStatusCode: null,
  //   //     errorType: 'Unknown',
  //   //   );
  //   // }
  // }

  @override
  String toString() =>
      'CustomException(type: $errorType, code: $errorStatusCode, message: $errorMessage)';
}