import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/data/local_data_sources/user_datasource.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/auth/login/controller/login_controller.dart';
import 'package:get/get.dart';

import '../controller/settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SettingsController(sl<AuthRepository>()));
    Get.lazyPut(() => LoginController(sl<AuthRepository>(), sl<StorageController>(), sl<LocalUserDataSource>()));
  }
}
