import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HostDateFormatter {
  DateTime dateTime;
  HostDateFormatter(this.dateTime);
  String getRemainingDays() {
    var days =
        DateUtils.getDaysInMonth(dateTime.year, dateTime.month) - dateTime.day;
    if (Get.locale == const Locale('en')) {
      switch (days) {
        case 1:
          return 'One day remaining until the end of the month';
        case 2:
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
        case 8:
        case 9:
        case 10:
        case 11:
        case 12:
        case 13:
        case 14:
        case 15:
        case 16:
        case 17:
        case 18:
        case 19:
        case 20:
        case 21:
        case 22:
        case 23:
        case 24:
        case 25:
        case 26:
        case 27:
        case 28:
        case 29:
        case 30:
        case 31:
          return "$days days remaining until the end of the month";
        default:
          return '';
      }
    } else {
      switch (days) {
        case 1:
          return 'باقي يوم واحد لنهاية الشهر';
        case 2:
          return 'باقي يومان لنهاية الشهر';
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
        case 8:
        case 9:
        case 10:
          return 'باقي $days أيام لنهاية الشهر';
        case 11:
        case 12:
        case 13:
        case 14:
        case 15:
        case 16:
        case 17:
        case 18:
        case 19:
        case 20:
        case 21:
        case 22:
        case 23:
        case 24:
        case 25:
        case 26:
        case 27:
        case 28:
        case 29:
        case 30:
        case 31:
          return 'باقي $days يوم لنهاية الشهر';
        default:
          return '';
      }
    }
  }
}
