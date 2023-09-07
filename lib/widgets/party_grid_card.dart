import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartyGridCard extends GetView<PartyController> {
  final int idx;
final bool isAdminRoom;
  const PartyGridCard({this.idx = -1,this.isAdminRoom=false, Key? key}) : super(key: key);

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
              height: Utils.mySize(context, isAdminRoom?160:200, height: true),
              width: Utils.mySize(context,isAdminRoom?400: 200, height: false),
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
                     height: isAdminRoom? Utils.mySize(context, 115, height: true):double.infinity,
                     width:double.infinity ,
                    decoration: BoxDecoration(
                      borderRadius:const BorderRadius.only(bottomRight:  Radius.circular(30),topLeft:   Radius.circular(15),topRight:   Radius.circular(15)),
                      gradient: LinearGradient(
                          begin: isAdminRoom?Alignment.centerRight: Alignment.topCenter,
                          end:isAdminRoom?Alignment.centerLeft: Alignment.bottomCenter,
                          colors:isAdminRoom?[
                            const Color.fromRGBO(65, 19, 110, 1),
                         const  Color.fromRGBO(89, 31, 135, 1),
                          ]: [
                        const    Color.fromRGBO(53, 55, 145, 1),
                         const   Color.fromRGBO(16, 37, 206, 0.1),
                          const  Color.fromRGBO(128, 36, 185, 0.92),
                          ]),
                          
                    ),
                    child:isAdminRoom? Image.asset("assets/images/adminroom1.gif",fit: BoxFit.cover,):null,
                    
                  ),
                 if(isAdminRoom)  Positioned(
                    bottom: 0,
                     child: Container(
                      width:  Utils.mySize(context,400, height: false),
                      height:  Utils.mySize(context,47, height: true),
                      // height: Utils.mySize(context, 100, height: true),
                      decoration: const BoxDecoration(
                        color:const Color(0xffDB449F),
                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(15),bottomRight: Radius.circular(15)),
                        
                      ),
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
                  Positioned(//followOptionButton(roomId: controller.liveRooms[idx]?.id
                    top: 10,
                    left: 10,
                    child: followOptionButton(roomId: controller.liveRooms[idx]?.id),
                  ),
                  
                  Positioned(
                      bottom:isAdminRoom?13: 50,
                      left: isAdminRoom?30:5,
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
              top:isAdminRoom?8 :40,
              
              left:isAdminRoom?70: 10,
              child:getSpecsCard(controller.getRoomTypeNameById(
                        controller.liveRooms[idx]?.type ?? 1)),
            ),
          ),
      if(isAdminRoom)   Positioned(
              bottom: 10,
              right: 20,
              child: Image.asset("assets/images/adminroom2.png",width: Utils.mySize(context, 67, height: false),height:Utils.mySize(context, 67, height: true),),
            ),
            
          Positioned(
            right:isAdminRoom?100: 3,
            left: 5,
            bottom:isAdminRoom?5: 10,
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
                      style:  TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color:isAdminRoom?Colors.white: Colors.grey),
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
