import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/agency.dart';
import '../../../widgets/my_image.dart';
import '../style.dart';
import '../widgets/id_number.dart';
import '../widgets/join_button.dart';

agencyDetails(
    {required Agency? agency,
    required bool inAgency,
    required bool fromSearch}) {
  return showModalBottomSheet(
    backgroundColor: Colors.transparent,
    context: Get.context!,
    isScrollControlled: true,
    builder: (context) => Container(
      height: fromSearch
          ? Utils.iphoneSize(630, height: false)
          : Utils.iphoneSize(619, height: false),
      margin: const EdgeInsets.symmetric(horizontal: 40),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        // gradient: agencyDetailsContainer,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(128, 216, 200, 0.57),
            offset: Offset(2, 3),
            blurRadius: 8,
          )
        ],
        color: Color.fromRGBO(230, 253, 249, 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            // color: Colors.red,
            height: Utils.iphoneSize(285, height: false),
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    height: Utils.iphoneSize(199, height: false),
                    decoration: BoxDecoration(
                        gradient: agencyDetailsCoverContainer,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromRGBO(128, 216, 200, 0.57),
                            offset: Offset(2, 3),
                            blurRadius: 8,
                          )
                        ],
                        image: DecorationImage(
                          opacity: 0.7,
                          fit: BoxFit.fill,
                          // image: AssetImage('assets/images/home_card_back.png'),
                          image: MyImage(
                            path: agency?.background,
                            defaultPath:
                                'assets/homecats/default-bg-agency.gif',
                          ).myImageProvider(),
                        )),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    height: Utils.iphoneSize(50, height: true),
                    margin: const EdgeInsets.only(top: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          width: Utils.iphoneSize(144, height: false),
                          height: Utils.iphoneSize(43, height: true),
                          decoration: BoxDecoration(
                            color: green,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Center(
                            child: Text(
                              style:
                                  shareTextAgencyDetails.copyWith(fontSize: 15),
                              'certified agency'.tr,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: Utils.iphoneSize(185, height: false),
                    width: Utils.iphoneSize(185, height: false),
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color.fromRGBO(245, 245, 245, 1),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(66, 194, 173, 0.24),
                          blurRadius: 9,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              width: 5,
                              color: const Color.fromRGBO(116, 224, 205, 1)),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: MyImage(
                              path: agency?.profile,
                              defaultPath:
                                  'assets/homecats/default-profile-agency.gif',
                            ).myImageProvider(),
                          )),
                    ),
                  ),
                ),
              ],
            ),
          ),
          FittedBox(
            child: Text(
                style: agencyNameDetails.copyWith(height: 1.3),
                Utils.crossLang(ar: agency?.nameAr, en: agency?.nameEn)),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            height: Utils.iphoneSize(52, height: false),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  width: 1, color: const Color.fromRGBO(227, 227, 227, 1)),
              color: const Color.fromRGBO(245, 245, 245, 1),
              // border: Border.all()
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IdNumber(
                      label: "رقم الوكالة",
                          labelen: "ID NUMBER",
                  color: gray,
                ),
                SizedBox(
                  width: Utils.iphoneSize(100, height: false),
                  child: Center(
                    child: FittedBox(
                      child: Text(
                          style: agencyNameDetails.copyWith(fontSize: 19),
                          '${agency?.uid}'),
                    ),
                  ),
                ),
                Utils.copyId(
                  text: '${agency?.uid}',
                  child: const Image(
                      image: AssetImage('assets/homecats/copy3.png')),
                ),
              ],
            ),
          ),
          Text(style: agencyDescription, 'description'.tr),
          SizedBox(
            height: Utils.iphoneSize(50, height: false),
            width: Utils.iphoneSize(230, height: false),
            child: Text(
                textAlign: TextAlign.center,
                maxLines: 2,
                style: agencyDescription.copyWith(height: 1.4, fontSize: 12),
                Utils.crossLang(
                    ar: agency?.descriptionAr, en: agency?.descriptionEn)),
          ),
          fromSearch & !inAgency
              ? const Padding(padding: EdgeInsets.all(10), child: JoinButton())
              : Container(),
        ],
      ),
    ),
  );
}
