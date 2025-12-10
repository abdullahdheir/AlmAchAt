import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_online_flag.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartyByCountryGridCard extends GetView<PartyController> {
  int idx = -1;

  PartyByCountryGridCard(index, {Key? key}) : super(key: key) {
    idx = index;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          InkWell(
            onTap: () async {
              // controller.selectedRoom.value = controller.countryRooms[idx];
              // Get.toNamed(AppRoute.ROOM_CHAT);
              await controller.joinToRoom(room: controller.countryRooms[idx]);
            },
            child: Container(
              height: Utils.mySize(context, 200, height: true),
              width: Utils.mySize(context, 200, height: false),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: grey,
                borderRadius: const BorderRadius.all(Radius.circular(15)),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                    ),
                  ),
                  Container(
                      height: Utils.mySize(context, 100, height: true),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            opacity: 0.8,
                            image: MyImage(
                              path: controller.countryRooms[idx]?.cover,
                              defaultPath: 'assets/homecats/logo.png',
                            ).myImageProvider(),
                            fit: BoxFit.fill),
                        color: pink,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(15)),
                      )),
                  Container(
                    height: Utils.mySize(context, 100, height: true),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color.fromRGBO(53, 55, 145, 1),
                            Color.fromRGBO(16, 37, 206, 0.1),
                            Color.fromRGBO(128, 36, 185, 0.92),
                          ]),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: SizedBox(
                        width: Utils.mySize(context, 80, height: false),
                        height: Utils.mySize(context, 25, height: true),
                        child: getCoinW(
                            controller.countryRooms[idx]?.coins ?? 0.00)),
                    // child: getCoinW('0'),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: getOnlineCard(
                        controller.countryRooms[idx]?.status == 'ACTIVE'
                            ? true
                            : false),
                  ),
                  Positioned(
                    top: 40,
                    left: 10,
                    child: getSpecsCard(controller.getRoomTypeNameById(
                        controller.countryRooms[idx]?.type ?? 1)),
                  ),
                  Positioned(
                      top: 70,
                      left: 5,
                      child: getRoomAvatars(
                          '${(controller.countryRooms[idx]?.mics ?? 0) + 1}',
                          controller.countryRooms[idx]?.members,
                          controller.countryRooms[idx]?.activeCount))
                ],
              ),
            ),
          ),
          Positioned(
            right: 10,
            top: 70,
            child: ProfileOnlineFlag(
              user: controller.countryRooms[idx]?.owner,
            ),
          ),
          Obx(
            () => Positioned(
              bottom: 15,
              left: 0,
              child:
                  followOptionButton(roomId: controller.countryRooms[idx]?.id),
            ),
          ),
          Positioned(
            right: 78,
            bottom: 10,
            child: SizedBox(
              height: Get.height / 25,
              width: Get.width / 5.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Flexible(
                    child: SizedBox(
                      height: Get.height / 50,
                      width: Get.width / 6,
                      child: FittedBox(
                        child: Text(
                          '${controller.countryRooms[idx]?.name}',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black.withOpacity(0.7)),
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: SizedBox(
                      height: Get.height / 70,
                      width: Get.width / 6,
                      child: FittedBox(
                        child: Text(
                          controller.countryRooms[idx]?.pinnedMessage ??
                              "اهلا وسهلا",
                          maxLines: 1,
                          style: const TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
