import 'package:alma_chat/Model/agency.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AgencyInfo extends StatelessWidget {
  final Agency? agency;
  final dynamic controller;

  const AgencyInfo({required this.agency, required this.controller, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          width: Utils.iphoneSize(
            428,
            height: false,
          ),
          height: Utils.iphoneSize(
            200,
            height: true,
          ),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(
                29,
              ),
              bottomRight: Radius.circular(
                29,
              ),
            ),
            color: Color.fromRGBO(
              25,
              163,
              247,
              1,
            ),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: Utils.iphoneSize(
                15,
                height: true,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(
                5,
              ),
              width: Utils.iphoneSize(
                402,
                height: false,
              ),
              height: Utils.iphoneSize(
                152,
                height: true,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  22,
                ),
                color: Colors.white,
              ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  children: [
                    SizedBox(
                      width: Utils.iphoneSize(
                        6,
                        height: false,
                      ),
                    ),
                    SizedBox(
                      width: Utils.iphoneSize(
                        95,
                        height: false,
                      ),
                      height: Utils.iphoneSize(
                        110,
                        height: true,
                      ),
                      child: MyImage(
                        path: agency!.profile,
                      ),
                    ),
                    SizedBox(
                      width: Utils.iphoneSize(
                        10,
                        height: false,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 2.8,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Agency name'.tr,
                                    style: const TextStyle(
                                      color: Color.fromRGBO(
                                        80,
                                        80,
                                        80,
                                        1,
                                      ),
                                      fontSize: 10,
                                      fontWeight: FontWeight.normal,
                                      height: 1.6,
                                    ),
                                  ),
                                  FittedBox(
                                    child: Text(
                                      Get.locale == const Locale('ar')
                                          ? agency!.nameAr!
                                          : agency!.nameEn!,
                                      style: const TextStyle(
                                        color: Color.fromRGBO(
                                          80,
                                          80,
                                          80,
                                          1,
                                        ),
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        height: 1.6,
                                      ),
                                      maxLines: 3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 3.6,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: Utils.iphoneSize(
                                      81,
                                      height: false,
                                    ),
                                    height: Utils.iphoneSize(
                                      20,
                                      height: true,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color.fromRGBO(
                                        74,
                                        173,
                                        148,
                                        1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        5,
                                      ),
                                    ),
                                    child: FittedBox(
                                      child: Text(
                                        'trusted agency'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                          height: 1.6,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: Utils.iphoneSize(
                                      5,
                                      height: true,
                                    ),
                                  ),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text(
                                        'iD :${agency!.uid}',
                                        style: const TextStyle(
                                          color: Color.fromRGBO(80, 80, 80, 1),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          height: 2,
                                        ),
                                      ),
                                      Utils.copyId(
                                          child: Image.asset(
                                            "assets/homecats/copy.png",
                                            color: Colors.black,
                                            width: Utils.iphoneSize(13,
                                                height: false),
                                            height: Utils.iphoneSize(13,
                                                height: false),
                                          ),
                                          text: agency!.uid.toString())
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              width: MediaQuery.of(context).size.width / 5,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  FittedBox(
                                    child: Text(
                                      'hosts list'.tr,
                                      style: const TextStyle(
                                        color: Color.fromRGBO(
                                          80,
                                          80,
                                          80,
                                          1,
                                        ),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        height: 1.6,
                                      ),
                                    ),
                                  ),
                                  FittedBox(
                                    child: Text(
                                      '${agency?.hostsCount!}',
                                      style: const TextStyle(
                                        color: Color.fromRGBO(
                                          80,
                                          80,
                                          80,
                                          1,
                                        ),
                                        fontSize: 12,
                                        fontWeight: FontWeight.normal,
                                        height: 1.6,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 15,
                              color: const Color.fromRGBO(
                                217,
                                217,
                                217,
                                1,
                              ),
                            ),
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              width: MediaQuery.of(context).size.width / 5,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  FittedBox(
                                    child: Text(
                                      'new hosts'.tr,
                                      style: const TextStyle(
                                        color: Color.fromRGBO(
                                          80,
                                          80,
                                          80,
                                          1,
                                        ),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        height: 1.6,
                                      ),
                                    ),
                                  ),
                                  FittedBox(
                                    child: Text(
                                      '${agency?.newHostsCount}',
                                      style: const TextStyle(
                                        color: Color.fromRGBO(
                                          80,
                                          80,
                                          80,
                                          1,
                                        ),
                                        fontSize: 12,
                                        fontWeight: FontWeight.normal,
                                        height: 1.6,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
