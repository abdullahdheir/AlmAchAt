import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../style.dart';
import 'profile_item_view.dart';

class TrophyAppBar extends StatelessWidget {
  const TrophyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    AppController appCount = Get.find<AppController>();
    return Container(
      height: Utils.iphoneSize(146, height: true),
      decoration: BoxDecoration(
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(25)),
          gradient: appBarBG,
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.12),
              offset: Offset(0, 4),
              blurRadius: 23,
              spreadRadius: 1,
            ),
          ]),
      child: Padding(
        padding: EdgeInsets.only(top: Utils.iphoneSize(10, height: true)),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding:
                    EdgeInsets.only(right: Utils.iphoneSize(20, height: false)),
                child: Row(
                  children: [
                    SizedBox(
                        width: Utils.iphoneSize(80, height: false),
                        height: Utils.iphoneSize(80, height: false),
                        child: ProfileItemView(
                            profileImage: appCount.user?.profileImage ?? '')),
                    const SizedBox(
                      width: 10,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(Utils.fullName(user: appCount.user)),
                        Row(
                          children: [
                            Row(
                              children: [
                                Text('iD: ${appCount.user?.uID}'),
                                const SizedBox(
                                  width: 2,
                                ),
                                Utils.copyId(
                                    child: const Image(
                                      color: Colors.black,
                                      image: AssetImage(
                                          'assets/homecats/copy-black.png'),
                                    ),
                                    text: appCount.user?.uID.toString()),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Padding(
              //   padding:
              //       EdgeInsets.only(left: Utils.iphoneSize(20, height: false)),
              //   child:
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.center,
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       const Text(
              //           style: TextStyle(
              //               color: Colors.black,
              //               fontSize: 9,
              //               fontWeight: FontWeight.w400),
              //           'إجمالي الدعم'),
              //       const SizedBox(
              //         height: 5,
              //       ),
              //       Container(
              //         height: Utils.iphoneSize(35, height: false),
              //         width: Utils.iphoneSize(75, height: false),
              //         decoration: BoxDecoration(
              //           color: Colors.white,
              //           borderRadius: BorderRadius.circular(10),
              //           boxShadow: const [
              //             BoxShadow(
              //               color: Color.fromRGBO(0, 0, 0, 0.15),
              //               offset: Offset(0, 2),
              //               blurRadius: 4,
              //             )
              //           ],
              //         ),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //           children: const [
              //             Image(
              //                 height: 20,
              //                 width: 20,
              //                 image: AssetImage('assets/homecats/diamonds.png')),
              //             Text('1234'),
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
