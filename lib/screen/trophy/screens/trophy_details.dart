import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/trophy/controller/trophy_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/my_elevated_btn.dart';
import '../constants.dart';
import '../widgets/list_item_view.dart';
import '../widgets/trophy_card.dart';

class TrophyDetails extends GetView<TrophyController> {
  final int idx;
  final List list;

  const TrophyDetails({required this.idx, required this.list, super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(children: [
        TrophyCard(
          list: list,
        ),
        nameListWidget[idx],
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _filter(indexFilter: 0),
            _filter(indexFilter: 1),
            _filter(indexFilter: 2),
          ],
        ),
        ListItemView(list: list),
      ]),
    );
  }

  _filter({required int indexFilter}) {
    List<String> nameFilter = [
      'daily'.tr,
      'weekly'.tr,
      'monthly'.tr,
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: MyElevatedButton(
        height: Utils.iphoneSize(32, height: false),
        width: Utils.iphoneSize(115, height: false),
        onPressed: () {
          controller.updateFilterSelected(indexFilter);
        },
        borderRadius: BorderRadius.circular(11),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.09),
            offset: Offset(2, 2),
            blurRadius: 5,
          ),
        ],
        color: controller.selectedFilter.value == indexFilter
            ? const Color.fromRGBO(245, 244, 244, 1)
            : const Color.fromRGBO(245, 244, 244, 0.46),
        child: Center(
            child: FittedBox(
          child: Text(
              style: const TextStyle(
                color: Color.fromRGBO(180, 101, 101, 1),
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              nameFilter[indexFilter]),
        )),
      ),
    );
  }
}
