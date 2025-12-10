import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/exceptions/exceptions.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:get/get.dart';

class ExceptionHandler {
  static handle(e, stacktrace) {
    Failure failure = Failure();
    if (e is ServerException) {
      failure.type = FailureType.response;
      failure.message = 'server error'.tr;
    } else if (e is ResponseException) {
      log('failure type response ${e.message} ${stacktrace}');
      failure.type = FailureType.response;
      failure.message = e.message;
    } else if (e is NetworkException) {
      failure.type = FailureType.network;
      failure.message = 'no internet connection'.tr;
    }
    return failure;
  }
}
