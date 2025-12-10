import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/levels/controller/level_controller.dart';
import 'package:alma_chat/screen/levels/widgets/levels_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/multi_widget.dart';
import '../../store/widgets/app_bar.dart';

class AllLevelsScreen extends GetView<LevelController> {
  const AllLevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          backgroundColor: Colors.white,
          appBar: const PreferredSize(
            preferredSize: Size.fromHeight(200),
            child: AppBarWidget(),
          ),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                _getTopSection(context),
                const Divider(
                  endIndent: 25,
                  indent: 25,
                  thickness: 2,
                  color: Color.fromRGBO(212, 212, 212, 1),
                ),
                const SizedBox(height: 5),
                Container(
                  width: Utils.iphoneSize(379, height: false),
                  height: Utils.iphoneSize(43, height: true),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(87, 56, 176, 1),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: Text(
                      'passed levels'.tr,
                      style: const TextStyle(
                        color: Color.fromRGBO(239, 215, 254, 1),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                controller.loading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: SizedBox(
                          height: Utils.iphoneSize(265, height: true),
                          child: Center(
                            child: _getLevels(
                              context,
                            ),
                          ),
                        ),
                      ),
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  width: Utils.iphoneSize(399, height: false),
                  height: Utils.iphoneSize(120, height: true),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(227, 227, 227, 1),
                    borderRadius: BorderRadius.circular(
                      9,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'level badge'.tr,
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          height: 1.6,
                          color: Color.fromRGBO(87, 56, 176, 1),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'The level badge will be displayed on your room, profile card and welcome menu. The higher the level, the more premium badges you will get.'
                              .tr,
                          maxLines: 3,
                          style: const TextStyle(
                            height: 1.2,
                            color: Color.fromRGBO(112, 112, 112, 1),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                const Divider(
                  endIndent: 25,
                  indent: 25,
                  thickness: 2,
                  color: Color.fromRGBO(212, 212, 212, 1),
                ),
                const SizedBox(height: 5),
                Container(
                  width: Utils.iphoneSize(379, height: false),
                  height: Utils.iphoneSize(43, height: true),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(170, 37, 37, 1),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Center(
                    child: Text(
                      'مستويات مجتازة',
                      style: TextStyle(
                        color: Color.fromRGBO(239, 215, 254, 1),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                LevelsContainer(
                  color: const Color.fromRGBO(63, 168, 105, 1),
                  start: 1000,
                  end: 1000,
                  title: 'daily login'.tr,
                  points: 351,
                ),
                const SizedBox(
                  height: 10,
                ),
                LevelsContainer(
                  color: const Color.fromRGBO(118, 78, 203, 1),
                  start: 7000,
                  end: 7000,
                  title: 'Entering the audio broadcasting room'.tr,
                  points: 452,
                ),
                const SizedBox(height: 10),
                LevelsContainer(
                  color: const Color.fromRGBO(118, 41, 137, 1),
                  start: 7000,
                  end: 7000,
                  title: 'Go up the mic and start chatting'.tr,
                  points: 452,
                ),
                const SizedBox(height: 10),
                const Divider(
                  endIndent: 25,
                  indent: 25,
                  thickness: 2,
                  color: Color.fromRGBO(212, 212, 212, 1),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  width: Utils.iphoneSize(399, height: false),
                  height: Utils.iphoneSize(120, height: true),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(227, 227, 227, 1),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'How to level up'.tr,
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                          height: 1.6,
                          fontWeight: FontWeight.bold,
                          color: Color.fromRGBO(87, 56, 176, 1),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'When you consume one diamond, you will get one experience point, which increases the number of experience points, and thus the level rises.'
                              .tr,
                          maxLines: 3,
                          style: const TextStyle(
                            height: 1.2,
                            color: Color.fromRGBO(112, 112, 112, 1),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
              ],
            ),
          ),
        ));
  }

  _getTopSection(context) {
    return Container(
      height: Utils.iphoneSize(130, height: true),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: Utils.iphoneSize(100, height: false),
            height: Utils.iphoneSize(100, height: false),
            decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage('assets/homecats/level30.png'),
                )),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: Utils.iphoneSize(20, height: true),
              ),
              FittedBox(
                child: Text(
                  'current level'.tr,
                  style: const TextStyle(
                    color: Color.fromRGBO(87, 56, 176, 1),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              SizedBox(
                height: Utils.iphoneSize(15, height: true),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.144,
                height: MediaQuery.of(context).size.height * 0.018,
                child: Transform.scale(
                  scale: 1.5,
                  child: getLevel(
                    controller.appController.user?.attractionProgress
                            ?.currentLevel ??
                        1,
                  ),
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: (){
                  Get.toNamed(AppRoute.AllLevelPrizes);
                },
                child: Container(
                  width: Utils.iphoneSize(113, height: false),
                  height: Utils.iphoneSize(32, height: true),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(192, 63, 150, 1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: FittedBox(
                      child: Text(
                        'levels bonus'.tr,
                        style: const TextStyle(
                          color: Color.fromRGBO(239, 215, 254, 1),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Container(
              //   width: Utils.iphoneSize(113, height: false),
              //   height: Utils.iphoneSize(32, height: true),
              //   decoration: BoxDecoration(
              //     color: const Color.fromRGBO(101, 71, 186, 1),
              //     borderRadius: BorderRadius.circular(
              //       6,
              //     ),
              //   ),
              //   child: Center(
              //     child: FittedBox(
              //       child: Text(
              //         'levels frames'.tr,
              //         style: const TextStyle(
              //           color: Color.fromRGBO(239, 215, 254, 1),
              //           fontSize: 11,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              // SizedBox(
              //   height: Utils.iphoneSize(10, height: true),
              // ),
            ],
          ),
        ],
      ),
    );
  }

  _getLevels(context) {
    return GridView.builder(
      itemCount: controller.levelsAll.length,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
      ),
      itemBuilder: (context, index) {
        final item = controller.levelsAll[index];
        return Column(
          children: [
            Image.asset(
              'assets/homecats/level30.png',
              width: Utils.iphoneSize(60, height: false),
              height: Utils.iphoneSize(60, height: false),
            ),
            FittedBox(
              child: Text(
                '${item?.name!}',
              ),
            ),
          ],
        );
      },
    );
  }
}
