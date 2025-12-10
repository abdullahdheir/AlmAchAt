// ignore_for_file: constant_identifier_names

import 'package:alma_chat/Service/Router/routes.dart';
import 'package:get/get.dart';

enum ActionType {
  OPEN_BAG,
}

class SystemMessage {
  static getActionCallback(String? type) {
    switch (type) {
      case 'open_bag':
        return Get.toNamed(AppRoute.BAG);
    }
  }
}
