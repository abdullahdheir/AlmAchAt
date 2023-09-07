import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class ManagementRoom extends GetView<PartyController> {
  final int idx;

  const ManagementRoom({this.idx = -1, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          InkWell(
            onTap: () async {
              // await controller.joinToRoom(room: controller.liveRooms[idx]);
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 1000),
              curve: Curves.easeInOutCubic,
              height: Utils.mySize(
                  context, controller.maximaizeMangementRoom.value ? 160 : 120,
                  height: true),
              width: Utils.mySize(context, 400, height: false),
              child: Stack(
                children: [
                  AnimatedContainer(

                    height: Utils.mySize(context,
                        controller.maximaizeMangementRoom.value ? 115 : 0,
                        height: true),
                    duration: Duration(milliseconds: 1000),
                    curve: Curves.easeInOutCubic,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                   AnimatedContainer(
                      duration: Duration(milliseconds: 1000),
                    alignment: Alignment.bottomCenter,
                    curve: Curves.easeInOutCubic,
                    height: Utils.mySize(context,
                        controller.maximaizeMangementRoom.value ? 120 : 0,
                        height: true),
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
                  AnimatedContainer(
                     
                    duration: Duration(milliseconds: 1000),
                    alignment: Alignment.bottomCenter,
                    curve: Curves.easeInOutCubic,
                    height: Utils.mySize(context,
                        controller.maximaizeMangementRoom.value ? 115 : 0,
                        height: true),
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(30),
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15)),
                      gradient: LinearGradient(
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                          colors: [
                            Color.fromRGBO(65, 19, 110, 1),
                            Color.fromRGBO(89, 31, 135, 1),
                          ]),
                    ),
                    child: Image.asset(
                      "assets/images/adminroom1.gif",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Obx(() {
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 1200),
                      alignment:controller.maximaizeMangementRoom.value ?Alignment.bottomCenter: Alignment.center,
                     
                      curve: Curves.easeInOutCubic,
                      
                       
                           
                        child: Container(
                          
                          width: Utils.mySize(context, 400, height: false),
                          height: Utils.mySize(context, 47, height: true),
                          // height: Utils.mySize(context, 100, height: true),
                          decoration: BoxDecoration(
                            color: Color(0xffDB449F),
                            borderRadius:
                                controller.maximaizeMangementRoom.value
                                    ? BorderRadius.only(
                                        bottomLeft: Radius.circular(15),
                                        bottomRight: Radius.circular(15))
                                    : BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 60,),
                               Column(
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
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
               SizedBox(width:20,),
                               getRoomAvatars(
                          '${(controller.liveRooms[idx]?.mics ?? 0) + 1}',
                          controller.liveRooms[idx]?.members,
                          controller.liveRooms[idx]?.activeCount),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: IconButton(
                                    onPressed: () {
                                      controller.maximaizeMangementRoom.value =
                                          !controller.maximaizeMangementRoom.value;
                                    },
                                    icon: Icon(
                                      controller.maximaizeMangementRoom.value
                                          ? Icons.arrow_drop_down_outlined
                                          : Icons.arrow_drop_up_outlined,
                                      color: Colors.white,
                                      size: 40,
                                    )),
                              ),
                            ],
                          ),
                        ),
                      
                    );
                  }),
                  if (controller.maximaizeMangementRoom.value)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: SizedBox(
                          width: Utils.mySize(context, 85, height: false),
                          height: Utils.mySize(context, 25, height: true),
                          child:
                              getCoinW(controller.liveRooms[idx]?.coins ?? 0)),
                    ),
                  if (controller.maximaizeMangementRoom.value)
                    Positioned(
                      //followOptionButton(roomId: controller.liveRooms[idx]?.id
                      top: 10,
                      left: 10,
                      child: followOptionButton(
                          roomId: controller.liveRooms[idx]?.id),
                    ),
                 
                ],
              ),
            ),
          ),
          if (controller.maximaizeMangementRoom.value)
            Obx(
              () => Positioned(
                top: 8,
                left: 70,
                child: getSpecsCard(controller
                    .getRoomTypeNameById(controller.liveRooms[idx]?.type ?? 1)),
              ),
            ),
       Obx(() =>    Positioned(
            bottom: controller.maximaizeMangementRoom.value ? 10 : 50,
            right: 20,
            child: Image.asset(
              "assets/images/adminroom2.png",
              width: Utils.mySize(context, 67, height: false),
              height: Utils.mySize(context, 67, height: true),
            ),
          ).animate().fadeIn(duration: Duration(milliseconds:controller.maximaizeMangementRoom.value ?2000: 1500,)),)
          
        ],
      ),
    );
  }
}
