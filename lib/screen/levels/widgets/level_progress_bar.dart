import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../../../Service/Debug/print.dart';

class LevelProgressBar extends StatelessWidget {
  const LevelProgressBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    User? user = Get.find<AppController>().user;
    int progressPercentage = user!.attractionProgress == null ? 1 : (user.attractionProgress?.progress ?? 0) * 100 ~/ (user.attractionProgress!.attractionLevel?.step ?? 1);
    log(progressPercentage);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Container(
          width: Utils.iphoneSize(395, height: false),
          height: Utils.iphoneSize(67, height: true),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(91, 69, 178, 1),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const FittedBox(
                        child: Text(
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                            '0')),
                    Image.asset(
                      'assets/images/eagle.png',
                      width: 25,
                      height: 25,
                    ),
                    Flexible(
                      child: FittedBox(
                        child: Text(
                          'LEVEL ${user.attractionProgress?.currentLevel}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Container(
                  height: Utils.iphoneSize(20, height: true),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: Utils.iphoneSize(225, height: false),
                        child: Slider(
                          value: progressPercentage.toDouble(),
                          onChanged: (v) {},
                          min: 0,
                          max: 100,
                          activeColor: const Color.fromRGBO(169, 158, 230, 1),
                          inactiveColor: const Color.fromRGBO(119, 119, 119, 0.6),
                        ),
                      ),
                      Column(
                        children: [
                          FittedBox(
                              child: Text(
                                  style: const TextStyle(
                                    color: Color.fromRGBO(91, 69, 178, 1),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                  '$progressPercentage%')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FittedBox(
                        child: Text(
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                            '${user.attractionProgress?.attractionLevel?.step}')),
                    Image.asset(
                      'assets/images/eagle.png',
                      width: 30,
                      height: 30,
                    ),
                    Flexible(
                      child: FittedBox(
                        child: Text(
                          'LEVEL ${(user.attractionProgress?.currentLevel ?? 0) + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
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
    );
  }
}
