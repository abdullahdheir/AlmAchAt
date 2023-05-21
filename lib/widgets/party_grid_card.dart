import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartyGridCard extends GetView<PartyController> {
  final int idx;

  const PartyGridCard({this.idx = -1, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          InkWell(
            onTap: () async {
              await controller.joinToRoom(room: controller.liveRooms[idx]);
            },
            child: SizedBox(
              height: Utils.mySize(context, 200, height: true),
              width: Utils.mySize(context, 200, height: false),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  Container(
                      // height: Utils.mySize(context, 100, height: true),
                      decoration: BoxDecoration(
                    image: DecorationImage(
                      opacity: 0.8,
                      image: MyImage(
                        path: controller.liveRooms[idx]?.cover,
                        defaultPath: 'assets/homecats/logo.png',
                      ).myImageProvider(),
                      fit: BoxFit.fill,
                    ),
                    color: pink,
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  )),
                  Container(
                    // height: Utils.mySize(context, 100, height: true),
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
                        width: Utils.mySize(context, 85, height: false),
                        height: Utils.mySize(context, 25, height: true),
                        child: getCoinW(controller.liveRooms[idx]?.coins ?? 0)),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: getSpecsCard(controller.getRoomTypeNameById(
                        controller.liveRooms[idx]?.type ?? 1)),
                  ),
                  Positioned(
                      bottom: 50,
                      left: 5,
                      child: getRoomAvatars(
                          '${(controller.liveRooms[idx]?.mics ?? 0) + 1}',
                          controller.liveRooms[idx]?.members,
                          controller.liveRooms[idx]?.activeCount))
                ],
              ),
            ),
          ),
          Obx(
            () => Positioned(
              bottom: 15,
              left: 0,
              child: followOptionButton(roomId: controller.liveRooms[idx]?.id),
            ),
          ),
          Positioned(
            right: 5,
            left: 5,
            bottom: 10,
            child: SizedBox(
              height: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Text(
                      '${controller.liveRooms[idx]?.name}',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      controller.liveRooms[idx]?.pinnedMessage ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey),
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
