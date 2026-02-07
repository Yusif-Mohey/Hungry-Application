// import 'package:dio/dio.dart';
// import 'package:hungry/core/network/api_error.dart';

// class ApiExceptions {
//   static ApiError handleError(DioException error) {
//     final statusCode = error.response?.statusCode;
//     final data = error.response?.data;
//     if (data is Map<String, dynamic> && data["message"] != null) {
//       return ApiError(message: data["message"], statusCode: statusCode);
//     }
//     switch (error.type) {
//       case DioExceptionType.connectionTimeout:
//         return ApiError(message: "Bad Connection");
//       case DioExceptionType.badResponse:
//         return ApiError(message: "Error is : ${error.toString()}");
//       default:
//         return ApiError(message: "Bad Connection");
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:hungry/core/network/api_error.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    if (statusCode != null) {
      if (data is Map<String, dynamic> && data['message'] != null) {
        return ApiError(message: data['message'], statusCode: statusCode);
      }
    }

    if (statusCode == 302) {
      return ApiError(message: 'This Email Already Taken', statusCode: statusCode);
    }

    print(statusCode);
    print(data);

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(
          message: "Connection timeout. Please check your internet connection",
        );
      case DioExceptionType.sendTimeout:
        return ApiError(message: "Request timeout. Please try again");
      case DioExceptionType.receiveTimeout:
        return ApiError(message: "Response timeout. Please try again");
      default:
        return ApiError(
          message: "An unexpected error occurred. Please try again",
        );
    }
  }
}














// if(statusCode == 302) {
//   return ApiError(message: 'The Email is Already Taken');
// }

// print('Error response: ${error.response?.data}');
// print('Status code: $statusCode');
//1:06:20
// Create ApiExceptions Class 
// Create ApiServices Class 
// Dont forget the indian Gay of liChees what he said :
//          " More LeetCode Problems , Fix LinkedIn Profile  , Good Protfilo , more Projects , More Applying Jobs"




/*

import 'package:dio/dio.dart';
import 'package:huungry/core/network/api_error.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    if (statusCode != null) {
      if (data is Map<String, dynamic> && data['message'] != null) {
        return ApiError(message: data['message'], statusCode: statusCode);
      }
    }

    if(statusCode == 302) {
      throw ApiError(message: 'This Email Already Taken');
    }


    print(statusCode);
    print(data);

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(message: "Connection timeout. Please check your internet connection");
      case DioExceptionType.sendTimeout:
        return ApiError(message: "Request timeout. Please try again");
      case DioExceptionType.receiveTimeout:
        return ApiError(message: "Response timeout. Please try again");
      default:
        return ApiError(message: "An unexpected error occurred. Please try again");
    }
  }
}














// if(statusCode == 302) {
//   return ApiError(message: 'The Email is Already Taken');
// }

// print('Error response: ${error.response?.data}');
// print('Status code: $statusCode');
 
*/