import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/data/local_data_sources/user_datasource.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/auth/login/controller/login_controller.dart';
import 'package:get/get.dart';

import '../../auth_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController(sl<AuthRepository>(), sl<StorageController>(), sl<LocalUserDataSource>()));
    Get.lazyPut(() => AuthController(authRepository: sl<AuthRepository>(), storageController: sl<StorageController>()));
  }
}
