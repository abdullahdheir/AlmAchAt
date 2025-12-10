import 'dart:io';
import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import '../Model/user.dart';
import 'Config/urls.dart';
import 'Debug/print.dart';

class Utils {




  static void openSnackBar({String title = '', String message = ''}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  static bool isDirectionRTL(String text) {
    final isRtl = Bidi.detectRtlDirectionality(text);
    log(isRtl);
    return isRtl;
  }

  static void showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: Colors.black54,
      textColor: Colors.white,
      gravity: ToastGravity.CENTER,
    );
  }

  static void maxScrollController(ScrollController scrollController) async {
    if (scrollController.hasClients) {
      // Get the full content height.
      final contentSize = scrollController.position.maxScrollExtent;

      scrollController.position.animateTo(
        contentSize,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  static void showSnackBar(
      {required BuildContext context, String message = ''}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'ok'.tr,
          textColor: Colors.yellow,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ));
  }
 static void showUpperSnackBar(String text) {
    Get.snackbar(
      'sorry'.tr,
      text,
      snackPosition: SnackPosition.TOP,
      borderRadius: 8.0,
      backgroundColor: Colors.black.withOpacity(0.7),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  static Future<void> showNotification({String? title, String? body}) async {
    AppController appCont = Get.find<AppController>();
    var androidDetails = const AndroidNotificationDetails(
        playSound: true, '0', 'message', importance: Importance.high);
    // var iosDetails = IOSNotificationDetails();
    var platformDetails = NotificationDetails(android: androidDetails);
    // NotificationDetails(android: androidDetails, iOS: iosDetails);

    // log('notifications log');
    await appCont.flutterLocalNotificationsPlugin
        .show(0, title, body, platformDetails);
  }

  static String detectFrame({required User user}) {
    // String frame = levelFrame(user);
    String frame = 'assets/level_frames/default-frame.png';
    var temp =
        user.settings?.firstWhereOrNull((element) => element.key == 'frame');
    // log('userFrameJson:${temp?.toJson().toString()}');
    if (temp != null) {
      frame = temp.value!;
    }
    // log('the frame is $frame');
    return frame;
  }

  static void printAll(String text) {
    final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
    pattern.allMatches(text).forEach((match) => log(match.group(0)));
  }

  static String durationsInDays({required String? date}) {
    String duration = '∞';
    try {
      var dateValue = DateFormat('yyyy-MM-dd').parseUTC(date ?? '').toLocal();
      var diff = dateValue.difference(DateTime.now().toLocal()).inDays;
      if (diff <= 0) {
        diff = 1;
      }
      duration = diff.toString();
    } catch (e) {
      duration = '∞';
    }
    return duration;
  }

  static String myDateFormat({required String? date, required bool full}) {
    String formattedDate = '';
    try {
      var dateValue =
          DateFormat("yyyy-MM-ddTHH:mm:ssZ").parseUTC(date ?? '').toLocal();
      if (full) {
        formattedDate = DateFormat.yMd().add_jm().format(dateValue);
      } else {
        formattedDate = DateFormat().add_jm().format(dateValue);
      }
    } catch (e) {
      formattedDate = '';
    }
    return formattedDate;
  }

  static String birthDateToAge({required String? date}) {
    try {
      const start = "-";
      const end = "-";
      final startIndex = date!.indexOf(start);
      final endIndex = date.indexOf(end, startIndex + start.length);
      int year = int.parse(date.substring(startIndex + start.length, endIndex));
      int age = DateTime.now().year - year;
      return age.toString();
    } catch (e) {
      return '';
    }
  }

  static void back() {
    // if (Get.isSnackbarOpen) {
    //   Get.closeAllSnackbars();
    // }
    // if ((Get.isDialogOpen!) || (Get.isBottomSheetOpen!) || Get.isOverlaysOpen) {
    //   // Navigator.of(Get.context!).pop();
    // }
    Get.back(closeOverlays: true, canPop: true);
    // Get.back();
  }

  static String moneyFormatter(number) {
    String price = number.toString();
    String priceInText = "";
    int counter = 0;
    for (int i = (price.length - 1); i >= 0; i--) {
      counter++;
      String str = price[i];
      if ((counter % 3) != 0 && i != 0) {
        priceInText = "$str$priceInText";
      } else if (i == 0) {
        priceInText = "$str$priceInText";
      } else {
        priceInText = ".$str$priceInText";
      }
    }
    return priceInText.trim();
  }

  static String fullName({User? user}) {
    return '${user?.firstName ?? ''} ${user?.lastName ?? ''}';
  }

  static double mySize(BuildContext context, double hardSize,
      {required bool height}) {
    double res;

    ///size of Galaxy note 9 screen
    if (height) {
      double temp = 797.7 / hardSize;
      res = MediaQuery.of(context).size.height / temp;
      // log(res);
    } else {
      double temp = 411.4 / hardSize;
      res = MediaQuery.of(context).size.width / temp;
      // log(res);
    }
    return res;
  }

  static double iphoneSize(double hardSize, {required bool height}) {
    double res;

    ///size of iPhone 13 pro max screen
    if (height) {
      double temp = 957 / hardSize;
      res = MediaQuery.of(Get.context!).size.height / temp;
      // log(res);
    } else {
      double temp = 428 / hardSize;
      res = MediaQuery.of(Get.context!).size.width / temp;
      // log(res);
    }
    return res;
  }

  static copyId({required child, required text}) {
    return GestureDetector(
        child: child,
        onTap: () {
          Clipboard.setData(ClipboardData(text: text));
          Utils.showToast('copied id successfully'.tr);
        });
  }

  static bool platformIOS =
      Theme.of(Get.context!).platform == TargetPlatform.iOS;

  static void openLoadingDialog() {
    if (Get.isSnackbarOpen) {
      Get.back();
    }
    if (Get.isDialogOpen!) return;
    Get.dialog(
      Container(
          alignment: Alignment.center,
          height: 100,
          width: 100,
          child: CircularProgressIndicator(
            color: pink,
          )),
      barrierDismissible: false,
    );
  }
  

  static ke(str) {
    return ValueKey('$str');
  }

  static int? parse(numberOrText) {
    if (numberOrText != null) {
      return int.tryParse(numberOrText.toString());
    } else {
      return null;
    }
  }

  static containerToTest(double width, double height, Color color) {
    return Container(
      width: width,
      height: height,
      color: color,
    );
  }

  static String crossLang({required String? ar, required String? en}) {
    if (ar == null) {
      return en ?? '';
    }
    if (en == null) {
      return ar;
    }
    if (Get.locale == const Locale('ar')) {
      return ar;
    }
    return en;
  }

  static String? addStorageUrl({required link}) {
    String? res;
    if (link != null) {
      if (link.toString().contains(RegExp(r'http', caseSensitive: false))) {
        res = link;
      } else {
        res = STORAGE_URL + link.toString();
      }
    } else {
      res = link;
    }
    res?.trim();
    return res;
  }

  static Color getCheckBoxColor(Set<MaterialState> states) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.pressed,
      MaterialState.hovered,
      MaterialState.focused,
      MaterialState.selected,
      MaterialState.error
    };
    if (states.contains(MaterialState.error)) {
      return Colors.red;
    } else if (states.any(interactiveStates.contains)) {
      return Colors.green;
    }
    return Colors.black26;
  }

  static String dateFormatterWithWeekDay(String date) {
    DateTime dateTime = DateTime.parse(date);
    String day = DateFormat('EEEE').format(dateTime);
    String hour = DateFormat('h:mm a').format(dateTime);
    String finalDate = '$day, $hour';

    return finalDate;
  }
  static Future<void> storeString( String access, int id) async {
  
  final externalStore = await getExternalStorageDirectory();
'/data/user/0/com.alma.alma_chat/app_flutter';
 
   File  tokenfile = File('${externalStore!.path}/token.txt');
   final fileExists =  await tokenfile.exists();
   if(fileExists){
    tokenfile.delete();
    tokenfile = File('${externalStore.path}/token.txt');
   tokenfile.writeAsString(access);
   }else{
     tokenfile.writeAsString(access);
   }
   
   
   File idfile = File('${externalStore.path}/id.txt');
    final idfileExists =  await idfile.exists();
   if(idfileExists){
    idfile.delete();
    idfile = File('${externalStore.path}/id.txt');
   idfile.writeAsString(id.toString()); 
   }else{
     idfile.writeAsString(id.toString());
   }
   
   


}

  static String dateFormatterWithWeekDayAr(String date) {
    DateTime dateTime = DateTime.parse(date);
    String day = DateFormat('EEEE').format(dateTime);
    String hour = DateFormat('h:mm a').format(dateTime);
    String dayAR = '';
    switch (day) {
      case 'Friday':
        dayAR = 'الجمعة';
        break;
      case 'Saturday':
        dayAR = 'السبت';
        break;
      case 'Sunday':
        dayAR = 'الأحد';
        break;
      case 'Monday':
        dayAR = 'الاثنين';
        break;
      case 'Tuesday':
        dayAR = 'الثلاثاء';
        break;
      case 'Wednesday':
        dayAR = 'الأدبعاء';
        break;
      case 'Thursday':
        dayAR = 'الخميس';
        break;
      default:
        break;
    }
    String finalDate = '$dayAR, $hour';
    return finalDate;
  }

static List<String> emojiImgs = [
    "assets/images/emoji/1.gif",
    "assets/images/emoji/2.gif",
    "assets/images/emoji/3.gif",
    "assets/images/emoji/4.gif",
    "assets/images/emoji/5.gif",
    "assets/images/emoji/6.gif",
    "assets/images/emoji/7.gif",
    "assets/images/emoji/8.gif",
    "assets/images/emoji/9.gif",
    "assets/images/emoji/10.gif",
    "assets/images/emoji/11.gif",
    "assets/images/emoji/13.gif",
    "assets/images/emoji/14.gif",
    "assets/images/emoji/15.gif",
    "assets/images/emoji/16.gif",
    "assets/images/emoji/17.gif",
    "assets/images/emoji/18.gif",
    "assets/images/emoji/19.gif",
    "assets/images/emoji/20.gif",
    "assets/images/emoji/21.gif",
    "assets/images/emoji/22.gif",
    "assets/images/emoji/23.gif",
    "assets/images/emoji/24.gif",
    "assets/images/emoji/25.gif",
    "assets/images/emoji/26.gif",
    "assets/images/emoji/27.gif",
    "assets/images/emoji/28.gif",
    "assets/images/emoji/29.gif",
    "assets/images/emoji/30.gif",
    "assets/images/emoji/31.gif",
    "assets/images/emoji/32.gif",
    "assets/images/emoji/33.gif",
    "assets/images/emoji/34.gif",
    "assets/images/emoji/35.gif",
    "assets/images/emoji/36.gif",
  ];
  static String levelFrame(User user) {
    List<String> levelsFrames = [
      'assets/level_frames/1.png',
      'assets/level_frames/10.png',
      'assets/level_frames/20.png',
      'assets/level_frames/30.png',
      'assets/level_frames/40.png',
      'assets/level_frames/50.png',
      'assets/level_frames/60.png',
      'assets/level_frames/70.png',
      'assets/level_frames/80.png',
      'assets/level_frames/90.png',
      'assets/level_frames/100.png',
      'assets/level_frames/150.png',
    ];
    final int val = user.attractionProgress?.currentLevel != null
        ? user.attractionProgress!.currentLevel! ~/ 10
        : 0;
    if ((user.attractionProgress?.currentLevel ?? 0) < 10) {
      return 'assets/level_frames/default-frame.png';
    }
    if (val >= 10 && val < 15) {
      return levelsFrames[10];
    }
    if (val == 15) {
      return levelsFrames[11];
    }
    switch (val) {
      case 0:
        return levelsFrames[0];
      case 1:
        return levelsFrames[1];
      case 2:
        return levelsFrames[2];
      case 3:
        return levelsFrames[3];
      case 4:
        return levelsFrames[4];
      case 5:
        return levelsFrames[5];
      case 6:
        return levelsFrames[6];
      case 7:
        return levelsFrames[7];
      case 8:
        return levelsFrames[8];
      case 9:
        return levelsFrames[9];
      default:
        return levelsFrames[0];
    }
  }
}
// static Options getOptions({
//   bool all = false,
//   bool accept = false,
//   bool withToken = false,
// }) {
//   Options options = Options(headers: {});
//
//   if (accept || all) {
//     options.headers!.addAll({'accept': 'application/json'});
//   }
//   if (withToken || all) {
//     // print(StorageController().token);
//     options.headers!.addAll({
//       "authorization": "Bearer ${StorageController().accessToken}",
//     });
//   }
//   return options;
// }
