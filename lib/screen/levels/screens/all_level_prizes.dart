import 'package:alma_chat/Model/attraction_level.dart';
import 'package:alma_chat/screen/levels/controller/level_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/multi_widget.dart';
import '../../../widgets/my_image.dart';
import '../../store/widgets/app_bar.dart';

class AllLevelsPrizesScreen extends GetView<LevelController> {
  const AllLevelsPrizesScreen({super.key});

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
                      'levels bonus'.tr,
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
                          // height: Utils.iphoneSize(265, height: true),
                          child: _getLevels(
                            context,
                          ),
                        ),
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
        ],
      ),
    );
  }

  _getLevels(context) {
    return GridView.builder(
      itemCount: controller.levelsAll.length,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, mainAxisSpacing: 30, childAspectRatio: 0.9),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final item = controller.levelsAll[index];
        //TODO add all prizes to all levels
        return _prizeDetails(prize: item?.prizes[0]);
      },
    );
  }

  _prizeDetails({AttractionPrize? prize}) {
    return Column(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'duration'.tr,
                      style: const TextStyle(
                        color: Color.fromRGBO(97, 109, 212, 1),
                      ),
                    ),
                    TextSpan(
                      text: prize!.duration.toString(),
                      style: const TextStyle(
                        color: Color.fromRGBO(97, 109, 212, 1),
                      ),
                    ),
                    TextSpan(
                      text: ' ${'day'.tr}',
                      style: const TextStyle(
                        color: Color.fromRGBO(97, 109, 212, 1),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            height: Utils.iphoneSize(130, height: true),
            width: Utils.iphoneSize(120, height: false),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: MyImage(path: prize.image).myImageProvider(),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ]);
  }
}
