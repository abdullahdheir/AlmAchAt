import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;

class PartyGridCard extends GetView<PartyController> {
  final int idx;
  final bool isAdminRoom;
  const PartyGridCard({this.idx = -1, this.isAdminRoom = false, Key? key})
      : super(key: key);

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
              height:
                  Utils.mySize(context, isAdminRoom ? 160 : 130, height: true),
              width:
                  Utils.mySize(context, isAdminRoom ? 400 : 200, height: false),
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
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(15),
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15)),
                      gradient: LinearGradient(
                          begin: isAdminRoom
                              ? Alignment.centerRight
                              : Alignment.topCenter,
                          end: isAdminRoom
                              ? Alignment.centerLeft
                              : Alignment.bottomCenter,
                          colors: isAdminRoom
                              ? [
                                  const Color.fromRGBO(65, 19, 110, 1),
                                  const Color.fromRGBO(89, 31, 135, 1),
                                ]
                              : [
                                  const Color.fromRGBO(53, 55, 145, 1),
                                  const Color.fromRGBO(16, 37, 206, 0.1),
                                  const Color.fromRGBO(128, 36, 185, 0.92),
                                ]),
                    ),
                  ),
                  if (isAdminRoom)
                    Positioned(
                      bottom: 0,
                      child: Container(
                        width: Utils.mySize(context, 400, height: false),
                        height: Utils.mySize(context, 47, height: true),
                        // height: Utils.mySize(context, 100, height: true),
                        decoration: const BoxDecoration(
                          color: const Color(0xffDB449F),
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(15),
                              bottomRight: Radius.circular(15)),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 0,
                    right: 12,
                    child: SizedBox(
                        height: Utils.mySize(context, 60, height: true),
                        child: getCoinAndType(
                            controller.liveRooms[idx]?.coins ?? 0)),
                  ),
                  Positioned(
                    //followOptionButton(roomId: controller.liveRooms[idx]?.id
                    top: 10,
                    left: 10,
                    child: followOptionButton(
                        roomId: controller.liveRooms[idx]?.id),
                  ),
                  Positioned(
                      bottom: 10,
                      left: 7,
                      child: getRoomAvatars(
                          '${(controller.liveRooms[idx]?.mics ?? 0) + 1}',
                          controller.liveRooms[idx]?.members,
                          controller.liveRooms[idx]?.activeCount))
                ],
              ),
            ),
          ),
          // Obx(
          //   () => Positioned(
          //     top: isAdminRoom ? 8 : 40,
          //     left: isAdminRoom ? 70 : 10,
          //     child: getSpecsCard(controller
          //         .getRoomTypeNameById(controller.liveRooms[idx]?.type ?? 1)),
          //   ),
          // ),
          Positioned(
            right: 7,
            bottom: 9,
            child: SizedBox(
              width: 120,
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
                      style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: isAdminRoom ? Colors.white : Colors.grey),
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

  Widget getCoinAndType(double count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 3, horizontal: 1),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(7),
                  bottomRight: Radius.circular(5))),
          child: Column(
            children: [
              const SizedBox(
                height: 4,
              ),
              Image.asset("assets/images/coin.png"),
              const SizedBox(
                height: 4,
              ),
              Image.asset("assets/images/type.png"),
            ],
          ),
        ),
        const SizedBox(
          width: 6,
        ),
        Column(
          children: [
            const SizedBox(
              height: 4,
            ),
            Text(
              intl.NumberFormat.compactCurrency(decimalDigits: 2, symbol: '')
                  .format(count),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 1,
            ),
            Text(
              controller
                  .getRoomTypeNameById(controller.liveRooms[idx]?.type ?? 1),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ],
    );
  }
}
