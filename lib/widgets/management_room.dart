import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ManagementRoom extends GetView<PartyController> {


  const ManagementRoom({ Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
        children: [
          InkWell(
            onTap: () async {
              await controller.joinToRoom(room: controller.adminRoom.value);
            },
            child: Container(
             
             
              height: Utils.mySize(
                  context, 160 ,
                  height: true),
              width: Utils.mySize(context, 400, height: false),
              child: Stack(
                children: [
                
                  AnimatedContainer(
                      duration: Duration(milliseconds: 1000),
                      alignment: Alignment.bottomCenter,
                      curve: Curves.easeInOutCubic,
                      height: Utils.mySize(context,
                         120,
                          height: true),
                      // height: Utils.mySize(context, 100, height: true),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          opacity: 0.8,
                          image: MyImage(
                            path: controller.adminRoom.value?.cover,
                            defaultPath: 'assets/homecats/logo.png',
                          ).myImageProvider(),
                          fit: BoxFit.fill,
                        ),
                        color: pink,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(15)),
                      )),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 1000),
                    alignment: Alignment.bottomCenter,
                    curve: Curves.easeInOutCubic,
                    height: Utils.mySize(context,
                   115,
                        height: true),
                 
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
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                     
                      alignment:  Alignment.bottomCenter
                         ,
                    
                      child: Container(
                        width: Utils.mySize(context, 400, height: false),
                        height: Utils.mySize(context, 47, height: true),
                        // height: Utils.mySize(context, 100, height: true),
                        decoration: const BoxDecoration(
                          color: Color(0xffDB449F),
                          borderRadius:  BorderRadius.only(
                                  bottomLeft: Radius.circular(15),
                                  bottomRight: Radius.circular(15))
                              ,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 60,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${controller.adminRoom.value?.name}',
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
                                    controller.adminRoom.value?.pinnedMessage ??
                                        '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            getRoomAvatars(
                                '${(controller.adminRoom.value?.mics ?? 0) + 1}',
                                controller.adminRoom.value?.members,
                               controller.adminRoom.value?.activeCount,
                                isManagmentRoom: true),
                           
                          ],
                        ),
                      ),
                    ),
               
                    Positioned(
                      top: 10,
                      right: 10,
                      child: SizedBox(
                          width: Utils.mySize(context, 85, height: false),
                          height: Utils.mySize(context, 25, height: true),
                          child:
                              getCoinW(controller.adminRoom.value?.coins ?? 0)),
                    ),
               
                    Positioned(
                      //followOptionButton(roomId: controller.liveRooms[idx]?.id
                      top: 10,
                      left: 10,
                      child: followOptionButton(
                          roomId: controller.adminRoom.value?.id),
                    ),
                ],
              ),
            ),
          ),
       
            Positioned(
                top: 8,
                left: 70,
                child: getSpecsCard(controller
                    .getRoomTypeNameById(controller.adminRoom.value?.type ?? 1)),
              ),
         Positioned(
              bottom:  10,
              right: 20,
              child: Image.asset(
                "assets/images/adminroom2.png",
                width: Utils.mySize(context, 67, height: false),
                height: Utils.mySize(context, 67, height: true),
              ),
            ),
        ],
      );
  }
}
