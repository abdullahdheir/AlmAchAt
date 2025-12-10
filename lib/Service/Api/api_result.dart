import 'default_response.dart';
import 'error_response.dart';

enum ApiResultType { success, failure }

abstract class ApiResult<T> {
  ApiResultType? type;
  dynamic data;
  String? message;
  String? detail;
  // Map<String,dynamic>? errors;

  factory ApiResult.success(Map<String, dynamic> data, String message) =>
      DefaultResponse<T>(data: data, message: message);

  factory ApiResult.successFromJson(Map<String, dynamic> json) =>
      DefaultResponse<T>(
        data: json,
        // status: json["status"] == null ? null : json["status"] == 1,
        // message: json["message"],
      );

  factory ApiResult.failure(String error) => ErrorResponse(
    message: error,
  );
  //factory ApiResult.failure(String error,{Map<String,String> errors}) => ErrorResponse<T>(message: error,errors: errors);

  factory ApiResult.failureFromJson(Map<String, dynamic> jsonFrom) =>
      ErrorResponse<T>(
        // errors: jsonFrom["errors"] == null ? null : jsonFrom['errors'],
        // errors: null,
        // status: jsonFrom["status"] == null ? null : jsonFrom["status"] == 1,
        // message: jsonFrom["message"],
          detail: jsonFrom['detail']);
}
