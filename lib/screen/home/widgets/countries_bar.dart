import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/country.dart';

class CountriesBar extends StatelessWidget {
  final Country? country;
  final CountryStatistics statistics;

  CountriesBar({required this.country, required this.statistics, Key? key})
      : super(key: key);

  final Shader linearGradient = const LinearGradient(
    colors: <Color>[
      // Colors.pink,
      // Colors.green
      Color(0Xff993aae),
      Color(0Xffea4ba7),
    ],
  ).createShader(
    const Rect.fromLTWH(
      0.0,
      0.0,
      400.0,
      70.0,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Container(
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 6,
                  height: MediaQuery.of(context).size.width / 6,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        scale: 0.5,
                        fit: BoxFit.fill,
                        image: MyImage(
                          path: country!.flag ?? " ",
                        ).myImageProvider(),
                      )),
                ),
                // Container(
                //   width: MediaQuery.of(context).size.width / 6,
                //
                //   decoration: BoxDecoration(
                //       color: Colors.red,
                //       borderRadius: BorderRadius.circular(
                //         100,
                //       ),
                //       image: DecorationImage(
                //         image: MyImage(
                //           path: country!.flag,
                //         ).myImageProvider(),
                //         fit: BoxFit.contain,
                //       )),
                //   // child: CircleAvatar(
                //   //   //radius: 25,
                //   //   backgroundImage: MyImage(
                //   //     path: country!.flag,
                //   //   ).myImageProvider(),
                //   // ),
                // ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Get.locale == const Locale('ar')
                            ? Text(
                                '${country!.nameAr}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  foreground: Paint()..shader = linearGradient,
                                ),
                              )
                            : Text(
                                '${country!.nameEn}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  foreground: Paint()..shader = linearGradient,
                                ),
                              ),
                        const SizedBox(
                          height: 12,
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 4 / 5,
                          child: FittedBox(
                            child: Row(
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '${statistics.rooms}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'number of rooms'.tr,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Container(
                                  color: const Color(0xffd9d9d9),
                                  width: 1,
                                  height: 30,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '${statistics.liveMembers}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'live members'.tr,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Container(
                                  color: const Color(0xffd9d9d9),
                                  width: 1,
                                  height: 30,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '${statistics.members}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'members'.tr,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            Container(
              padding: const EdgeInsets.all(
                8,
              ),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(7),
                color: Colors.red,
                gradient: const LinearGradient(
                  colors: [
                    Color(0Xff20368a),
                    Color(0Xff9437b1),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Center(
                child: Text(
                  'available now'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            // const SizedBox(
            //   height: 8,
            // ),
          ],
        ),
      ),
    );
  }
}
