import 'package:alma_chat/Model/notification.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';

class NotificationsController extends GetxController {
  RxList<Notification?> allNotifications = <Notification?>[].obs;
  RxList<Notification?> showedNotifications = <Notification?>[].obs;
  RxList<Notification?> newShowedNotifications = <Notification?>[].obs;
  RxList<Notification?> oldShowedNotifications = <Notification?>[].obs;
  RxBool onlyNewNotifications = false.obs;
  RxBool onlyUnreadNotifications = false.obs;
  RxBool markAllAsRead = false.obs;
  RxBool loading = true.obs;

  @override
  void onInit() {
    fetchNotifications();
    super.onInit();
  }

  fetchNotifications() async {
    loading.value = true;
    final result = await UserRepository().fetchNotifications();
    result.fold((l) {
      allNotifications.value = l;
      showedNotifications.clear();
      showedNotifications.addAll(allNotifications);
      sortNewAndOldNotifications(showedNotifications);
    }, (r) {
      Utils.openSnackBar(title: 'failed'.tr);
    });
    loading.value = false;
  }

  markAllNotificationsAsRead() async {
    markAllAsRead.value = true;
    List<int> ids = [];
    for (var item in allNotifications) {
      ids.add(item!.id!);
    }
    final result = await UserRepository().readNotifications(ids);
    result.fold((l) {
      Get.back();
    }, (r) {
      Get.back();
      Utils.openSnackBar(title: r.message!);
    });
    fetchNotifications();
  }

  showOnlyUnreadNotifications(value) {
    onlyUnreadNotifications.value = value;
    showedNotifications.clear();
    if (onlyUnreadNotifications.value == true) {
      for (var item in allNotifications) {
        if (item!.isRead == 0) {
          showedNotifications.add(item);
        }
      }
    } else {
      showedNotifications.addAll(allNotifications);
    }
    sortNewAndOldNotifications(showedNotifications);
  }

  showOnlyNewNotifications(value) {
    onlyNewNotifications.value = value;
    showedNotifications.clear();
    showedNotifications.addAll(allNotifications);
    sortNewAndOldNotifications(showedNotifications);
    // newShowedNotifications.clear();
    // if (onlyNewNotifications.value == true) {
    //   for (var item in allNotifications) {
    //     if (DateTime.now()
    //             .difference(DateTime.parse(item!.createdAt!))
    //             .inDays <=
    //         3) {
    //       newShowedNotifications.add(item);
    //     }
    //   }
    // } else {
    //   oldShowedNotifications.addAll(allNotifications);
    // }
  }

  sortNewAndOldNotifications(List<Notification?> all) {
    newShowedNotifications.clear();
    oldShowedNotifications.clear();
    for (var item in all) {
      if (DateTime.now().difference(DateTime.parse(item!.createdAt!)).inDays <=
          3) {
        newShowedNotifications.add(item);
      } else {
        oldShowedNotifications.add(item);
      }
    }
  }

  String formatDate(String createdAt) {
    String mainDate;
    DateTime date = DateTime.parse(createdAt);
    if (DateTime.now().difference(date).inDays == 0) {
      mainDate = 'today'.tr;
    } else if (DateTime.now().difference(date).inDays == 1) {
      mainDate = 'a day ago'.tr;
    } else if (DateTime.now().difference(date).inDays == 2) {
      mainDate = 'two days ago'.tr;
    } else if (DateTime.now().difference(date).inDays == 3) {
      mainDate = 'three days ago'.tr;
    } else {
      mainDate = '${date.day}-${date.month}-${date.year}';
    }
    return mainDate;
  }

  String timeFormat(String createdAt) {
    String time = "";
    DateTime dateTime = DateTime.parse(createdAt);
    if (dateTime.hour > 12) {
      time = "${dateTime.hour - 12}:${minutesFormat(dateTime)} PM ";
    } else if (dateTime.hour == 12) {
      time = "${dateTime.hour}:${minutesFormat(dateTime)} PM ";
    } else if (dateTime.hour == 0) {
      time = "${dateTime.hour + 12}:${minutesFormat(dateTime)} AM ";
    } else if (dateTime.hour < 12) {
      time = "${dateTime.hour}:${minutesFormat(dateTime)} AM ";
    }
    return time;
  }

  String minutesFormat(DateTime dateTime) {
    String minutes = "";
    if (dateTime.minute >= 0 && dateTime.minute <= 9) {
      minutes = "0${dateTime.minute}";
    } else {
      minutes = "${dateTime.minute}";
    }
    return minutes;
  }
}
