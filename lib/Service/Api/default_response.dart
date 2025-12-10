import 'dart:convert';

import 'api_result.dart';

class DefaultResponse<T> with ApiResult<T> {
  DefaultResponse({
    this.data,
    this.status,
    this.message,
  }) {
    super.type = ApiResultType.success;
    super.data = data;
    super.message = message;
  }

  final Map<String, dynamic>? data;
  final bool? status;
  final String? message;

  factory DefaultResponse.fromRawJson(String str) =>
      DefaultResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DefaultResponse.fromJson(Map<String, dynamic> json) =>
      DefaultResponse(
        data: json["data"],
        status: json["status"] == null ? null : json["status"] == 1,
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data,
        "status": status,
        "message": message,
      };
}
