import 'package:alma_chat/app_version.dart';
import 'package:get/get.dart';

import '../../Service/storage_controller.dart';
import '../../app_controller.dart';

class AppHeaders {
  static Map<String, dynamic> headers({Map<String, dynamic>? extra}) {
    Map<String, dynamic> heads = {
      'Accept': 'application/json',
      'x-localization': 'ar',
       'x-version':AppVersion.appVersion
    };
    if (extra != null) heads.addAll(extra);
    return heads;
  }

  static Map<String, dynamic> authHeaders({Map<String, dynamic>? extra}) {
   
    String token = StorageController().accessToken;
    Map<String, dynamic> heads = {'Accept': 'application/json', 'Authorization': 'Bearer $token', 'x-version':AppVersion.appVersion};
    if (extra != null) heads.addAll(extra);
    return heads;
  }
}
