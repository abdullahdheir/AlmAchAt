import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'widgets/list_name_in_trophy.dart';

List<String> bgAssetImage = [
  'assets/homecats/trophy-bg-0.png',
  'assets/homecats/trophy-bg-1.png',
  'assets/homecats/trophy-bg-2.png',
];

List<Color> selectedButtonColor = [
  const Color.fromRGBO(141, 0, 164, 0.53),
  const Color.fromRGBO(244, 109, 149, 1),
  const Color.fromRGBO(255, 190, 92, 1),
];

List<Color> buttonColor = [
  const Color.fromRGBO(228, 179, 236, 1),
  const Color.fromRGBO(255, 141, 175, 1),
  const Color.fromRGBO(255, 196, 141, 1),
];

List<String> namesButton = [
  'beauty ranking'.tr,
  'heroes'.tr,
  'rooms'.tr,
];

List<Widget> nameListWidget = [
  ListNameInTrophy(
      text: 'beauty ranking list'.tr, color: const Color.fromRGBO(232, 69, 108, 0.5)),
   ListNameInTrophy(
      text: 'heroes list'.tr, color: const Color.fromRGBO(244, 109, 149, 1)),
  ListNameInTrophy(
      text: 'rooms list'.tr, color: const Color.fromRGBO(255, 190, 92, 1)),
];
