import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/trophy/controller/trophy_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../style.dart';
import 'noData.dart';
import 'profile_item_view.dart';

class TrophyCard extends GetView<TrophyController> {
  final List list;

  const TrophyCard({required this.list, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.iphoneSize(214, height: true),
      width: Utils.iphoneSize(379, height: false),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(19),
          gradient: trophyCard,
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.12),
              offset: Offset(0, 4),
              blurRadius: 23,
              spreadRadius: 1,
            )
          ]),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (list.length >= 3) ...[
                _rank(idx: 1),
                _rank(idx: 0),
                _rank(idx: 2),
              ] else if (list.length >= 2) ...[
                _rank(idx: 1),
                _rank(idx: 0),
              ] else if (list.isNotEmpty) ...[
                _rank(idx: 0),
              ] else ...[
                noData(
                    message: controller.selectedTab.value == 2
                        ? 'لا يوجد غرف حتى الآن'
                        : 'لا يوجد مستخدمين حتى الآن'),
              ]
            ],
          ),
        ),
      ),
    );
  }

  _rank({required int idx}) {
    return Container(
      width: idx == 0
          ? Utils.iphoneSize(95, height: false)
          : Utils.iphoneSize(80, height: false),
      margin: idx == 0
          ? EdgeInsets.only(bottom: Utils.iphoneSize(22, height: true))
          : EdgeInsets.symmetric(vertical: Utils.iphoneSize(20, height: true)),
      child: list[idx] != null
          ? controller.selectedTab.value == 2
              ? _cardDetails(
                  indexRank: idx,
                  name: list[idx].name ?? '',
                  image: list[idx].image ?? '',
                  diamonds: list[idx].totalDiamonds)
              : _cardDetails(
                  indexRank: idx,
                  name: '${list[idx].firstName} ${list[idx].lastName}',
                  image: list[idx].profileImage ?? '',
                  diamonds: list[idx].totalDiamonds)
          : const SizedBox(),
    );
  }

  _cardDetails(
      {required int indexRank,
      required String image,
      required String name,
      required int diamonds}) {
    return Stack(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Opacity(
                opacity: 0.20,
                child:
                    Center(child: Text(style: rankNumber, '${indexRank + 1}'))),
          ],
        ),
        Align(
          alignment: Alignment.center,
          child: SizedBox(
            height: indexRank == 0
                ? Utils.iphoneSize(80, height: false)
                : Utils.iphoneSize(65, height: false),
            width: indexRank == 0
                ? Utils.iphoneSize(80, height: false)
                : Utils.iphoneSize(65, height: false),
            // child: _profileImage(urlImg: 'dcds'),
            child: ProfileItemView(
              profileImage: image,
            ),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Center(
                child: FittedBox(
                    child: Text(
                        style: mainButtonText.copyWith(fontSize: 10), name))),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(7),
                  color: Colors.transparent,
                ),
                child: FittedBox(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                            style: mainButtonText.copyWith(fontSize: 12),
                            diamonds.toString()),
                        Image(
                            height: Utils.iphoneSize(20, height: false),
                            width: Utils.iphoneSize(20, height: false),
                            image: const AssetImage(
                                'assets/homecats/diamonds.png')),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
