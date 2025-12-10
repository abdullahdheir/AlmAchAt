import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExpansionData {
  ExpansionData(this.main, this.body, this.isExpanded);
  Widget main;
  Widget body;
  RxBool isExpanded;
}
