import 'package:get/state_manager.dart';

class BottomController extends GetxController {
  RxInt selectedIndex = 0.obs;
  RxInt unreadMessagesCount = 0.obs;

  bool noUnreadMessages() => unreadMessagesCount.value == 0;

  String getUnreadMessagesCount() {
    if (unreadMessagesCount.value > 99) return '+99';
    return '${unreadMessagesCount.value}';
  }

// get selectedIndex => null;
}
