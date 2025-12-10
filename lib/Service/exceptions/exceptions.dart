class BaseException implements Exception {
  String? message;
  BaseException({this.message});
}

class NetworkException extends BaseException {}

class ServerException extends BaseException {}

class ResponseException extends BaseException {
  ResponseException({required super.message});
}
