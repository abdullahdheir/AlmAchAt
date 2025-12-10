import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';

class BagDialog extends StatelessWidget {
  final User user;
  const BagDialog(this.user, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: Utils.iphoneSize(220, height: true),
        child: Stack(
          children: [
            Container(
              height: Utils.iphoneSize(220, height: true),
              color: Colors.transparent,
            ),
            Align(
              alignment: Alignment.center,
              child: Card(
                color: Colors.transparent,
                elevation: 0,
                child: Container(
                  height: Utils.iphoneSize(167, height: true),
                  width: Utils.iphoneSize(357, height: false),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      24,
                    ),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.fromRGBO(
                          124,
                          106,
                          231,
                          1,
                        ),
                        Color.fromRGBO(
                          82,
                          60,
                          146,
                          1,
                        ),
                        Color.fromRGBO(
                          43,
                          22,
                          104,
                          0.97,
                        ),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: Utils.iphoneSize(
                              65,
                              height: true,
                            ),
                            width: Utils.iphoneSize(
                              100,
                              height: false,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: () => Get.back(),
                                  child: Container(
                                    height: Utils.iphoneSize(30, height: false),
                                    width: Utils.iphoneSize(30, height: false),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                          'assets/rooms/share/close.gif',
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                 Text(
                                  'don\'t wear it'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: Utils.iphoneSize(
                              60,
                              height: true,
                            ),
                            width: Utils.iphoneSize(
                              100,
                              height: false,
                            ),
                            child: const Center(
                              child: Text(
                                'الإطار الذهبي',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: Utils.iphoneSize(
                              65,
                              height: true,
                            ),
                            width: Utils.iphoneSize(
                              100,
                              height: false,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: () => Get.back(),
                                  child: Container(
                                    height: Utils.iphoneSize(30, height: false),
                                    width: Utils.iphoneSize(30, height: false),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                          'assets/images/agree.png',
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                 Text(
                                  'wear it'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: Utils.iphoneSize(
                                75,
                                height: false,
                              ),
                              height: Utils.iphoneSize(
                                20,
                                height: true,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  17,
                                ),
                                color: const Color.fromRGBO(
                                  189,
                                  194,
                                  237,
                                  1,
                                ),
                                border: Border.all(
                                  color: Colors.white,
                                ),
                              ),
                              child: Center(
                                child: RichText(
                                  text:  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'duration'.tr,
                                        style: const TextStyle(
                                          color: Color.fromRGBO(
                                            47,
                                            10,
                                            88,
                                            1,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: '7 أيــام',
                                        style: TextStyle(
                                          color: Color.fromRGBO(
                                            47,
                                            10,
                                            88,
                                            1,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Expanded(
                              child: SizedBox(),
                            ),
                            Container(
                              width: Utils.iphoneSize(
                                75,
                                height: false,
                              ),
                              height: Utils.iphoneSize(
                                20,
                                height: true,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  17,
                                ),
                                color: const Color.fromRGBO(
                                  189,
                                  194,
                                  237,
                                  1,
                                ),
                                border: Border.all(
                                  color: Colors.white,
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  '1.000.000',
                                  style: TextStyle(
                                    color: Color.fromRGBO(
                                      47,
                                      10,
                                      88,
                                      1,
                                    ),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                width: Utils.iphoneSize(
                  279,
                  height: false,
                ),
                height: Utils.iphoneSize(
                  40,
                  height: true,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(
                    73,
                    59,
                    155,
                    1,
                  ),
                  borderRadius: BorderRadius.circular(
                    12,
                  ),
                ),
                child: Center(
                  child: Text(
                    'do you want to wear this?'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: ProfileImageWithGifFrame(
                user: user,
                ifEdited: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
