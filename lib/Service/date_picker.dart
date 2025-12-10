import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:datepicker_dropdown/datepicker_dropdown.dart';
import 'package:flutter/material.dart';

class DatePicker extends StatelessWidget {
  bool ifChanged = false;

  bool dayChanged = false;

  bool monthChanged = false;

  bool yearChanged = false;

  String? day = '1';
  String? month = 'May';
  String? year = '2000';

  DatePicker({this.year, this.day, this.month, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownDatePicker(
      yearFlex: 3,
      dayFlex: 3,
      monthFlex: 4,
      icon: const Icon(
        Icons.arrow_drop_down,
        color: Colors.grey,
        size: 16,
      ),
      isExpanded: true,
      isDropdownHideUnderline: true,
      textStyle: text_style_vsmall_black,
      hintTextStyle: text_style_vsmall_black.copyWith(fontSize: 10),
      boxDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: Colors.white,
      ),
      startYear: 1970,
      endYear: 2010,
      width: 6,
      hintDay: 'Day',
      hintMonth: 'Month',
      hintYear: 'Year',
      onChangedDay: (value) {
        log('onChangedDay: $value');
        day = value.toString();
        ifChanged = true;
        dayChanged = true;
      },
      onChangedMonth: (value) {
        log('onChangedMonth: $value');
        int temp = int.parse(value ?? '1');
        log(listMonths.elementAt(temp - 1)['value']);
        // month=value.toString();
        month = listMonths.elementAt(temp - 1)['value'];
        ifChanged = true;
        monthChanged = true;
      },
      onChangedYear: (value) {
        log('onChangedYear: $value');
        year = value.toString();
        ifChanged = true;
        yearChanged = true;
      },
    );
  }

  List<dynamic> listMonths = [
    {"id": 1, "value": "January"},
    {"id": 2, "value": "February"},
    {"id": 3, "value": "March"},
    {"id": 4, "value": "April"},
    {"id": 5, "value": "May"},
    {"id": 6, "value": "June"},
    {"id": 7, "value": "July"},
    {"id": 8, "value": "August"},
    {"id": 9, "value": "September"},
    {"id": 10, "value": "October"},
    {"id": 11, "value": "November"},
    {"id": 12, "value": "December"}
  ];
}
