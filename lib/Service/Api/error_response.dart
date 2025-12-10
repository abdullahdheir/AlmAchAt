import 'dart:convert';

import 'package:alma_chat/Service/Api/api_result.dart';

class ErrorResponse<T> with ApiResult<T> {
  final Map<String, dynamic>? errors;
  final bool? status;
  final String? message;
  final String? detail;

  ErrorResponse({
    this.errors,
    this.status,
    this.message,
    this.detail,
  }) {
    super.type = ApiResultType.failure;
    super.message = message;

    //   super.errors = errors;
  }

  factory ErrorResponse.fromRawJson(String str) =>
      ErrorResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ErrorResponse.fromJson(Map<String, dynamic> jsonFrom) =>
      ErrorResponse(
          errors: jsonFrom["errors"] == null ? null : jsonFrom['errors'],
          status: jsonFrom["status"],
          message: jsonFrom["message"],
          detail: jsonFrom['detail']);

  Map<String, dynamic> toJson() => {
    "errors": errors,
    "status": status,
    "message": message,
    'detail': detail,
  };
}
