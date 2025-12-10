import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/levels/controller/level_controller.dart';
import 'package:alma_chat/screen/levels/widgets/level_progress_bar.dart';
import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../../../Service/util.dart';
import '../../../app_controller.dart';

class MainLevelScreen extends GetView<LevelController> {
  const MainLevelScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(47, 29, 114, 1),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBarWidget(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _getTopSection(context),
          const SizedBox(height: 15),
           LevelProgressBar(),
          const SizedBox(height: 15),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Utils.iphoneSize(18, height: false),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: Utils.iphoneSize(157, height: false),
                      height: Utils.iphoneSize(33, height: true),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(156, 65, 212, 1),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: FittedBox(
                        child: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Center(
                            child: Text(
                              'level up method'.tr,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(15, height: true),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text(
                            '• ',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Text(
                              'Your level increases gradually as you continue to gain experience points'.tr,
                              maxLines: 3,
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(15, height: true),
                    ),
                    Container(
                      width: Utils.iphoneSize(157, height: false),
                      height: Utils.iphoneSize(33, height: true),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(156, 65, 212, 1),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Center(
                        child: FittedBox(
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Text(
                              'How to increase experience points'.tr,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(15, height: true),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          '• ',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          'Party inside the room'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(5, height: true),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          '• ',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        FittedBox(
                          child: Text(
                            'Send gifts using coins'.tr,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(5, height: true),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text(
                            '• ',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            'Complete the required tasks and get an increase in experience points'.tr,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(35, height: true),
                    ),
                    InkWell(
                      onTap: () {
                        Get.toNamed(
                          AppRoute.AllLevels,
                        );
                      },
                      child: Container(
                        width: Utils.iphoneSize(389, height: false),
                        height: Utils.iphoneSize(48, height: true),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromRGBO(91, 69, 178, 1),
                              Color.fromRGBO(156, 69, 178, 1),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'Watch all levels'.tr,
                            style: const TextStyle(
                              color: Color.fromRGBO(236, 205, 255, 1),
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _getTopSection(BuildContext context) {
    User? user = Get.find<AppController>().user;
    return Stack(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width,
          height: Utils.iphoneSize(310, height: true),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: Utils.iphoneSize(246, height: true),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
              child: Image.asset(
                'assets/homecats/level-banner.png',
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: Utils.iphoneSize(107, height: false),
                  height: Utils.iphoneSize(27, height: true),
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(95, 58, 173, 1),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: FittedBox(
                    child: Center(
                      child: Text(
                        'current level'.tr,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  width: Utils.iphoneSize(140, height: false),
                  height: Utils.iphoneSize(140, height: false),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(95, 58, 173, 1),
                  ),
                  child: Container(
                    width: Utils.iphoneSize(100, height: false),
                    height: Utils.iphoneSize(100, height: false),
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/homecats/level30.png'),
                        )),
                  ),
                ),
                Container(
                  width: Utils.iphoneSize(107, height: false),
                  height: Utils.iphoneSize(27, height: true),
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(95, 58, 173, 1),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Center(
                    child: Text(
                      'LEVEL.${user?.attractionProgress?.currentLevel}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
