import 'package:alma_chat/app_controller.dart';
import 'package:get/get.dart';

class VipController extends GetxController {
  final appController = Get.find<AppController>();
  canSendImage() {
    final vip = appController.user?.vip;
    final check = vip?.privileges
        .firstWhereOrNull((element) => element.guardName == 'send_image');
    return check != null ? true : false;
  }
}
