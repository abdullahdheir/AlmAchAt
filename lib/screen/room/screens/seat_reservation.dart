import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/mic_request_card.dart';

class SeatReservation extends StatefulWidget {
  const SeatReservation({super.key});

  @override
  State<SeatReservation> createState() => _SeatReservationState();
}

class _SeatReservationState extends State<SeatReservation> {
  final controller = Get.find<RoomChatController>();
  @override
  void initState() {
   
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff310B4F),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child:
                  Image.asset("assets/images/pagebcak.png", fit: BoxFit.cover),
            ),
            Positioned(
                top: 10,
                right: Get.locale == const Locale('ar')
                    ? .33 * MediaQuery.of(context).size.width
                    : null,
                left: Get.locale != const Locale('ar')
                    ? .33 * MediaQuery.of(context).size.width
                    : null,
                child: Text(
                  "حجز المقعد\n Seat reservation",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                )),
            Positioned(
                top: 60,
                right: Get.locale == const Locale('ar')
                    ? .13 * MediaQuery.of(context).size.width
                    : null,
                left: Get.locale != const Locale('ar')
                    ? .13 * MediaQuery.of(context).size.width
                    : null,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ))),
            Positioned(
                top: 100,
                right: Get.locale == const Locale('ar')
                    ? .15 * MediaQuery.of(context).size.width
                    : null,
                left: Get.locale != const Locale('ar')
                    ? .15 * MediaQuery.of(context).size.width
                    : null,
                child: Text(
                  "back".tr,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                  textDirection: Get.locale == const Locale('ar')
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                )),
            Positioned(
                top: 90,
                right: .34 * MediaQuery.of(context).size.width,
                child: Container(
                    width: Utils.mySize(context, 130, height: false),
                    height: Utils.mySize(context, 130, height: true),
                    decoration: BoxDecoration(
                        // border: Border.all(width: 5,color: const Color(0xffDA55B5)),
                        borderRadius: BorderRadius.circular(100),
                        shape: BoxShape.rectangle),
                    child: ClipOval(
                      child: Image.asset("assets/images/armchair.gif",
                          fit: BoxFit.cover),
                    ))),
            Positioned(
                top: 90,
                right: .34 * MediaQuery.of(context).size.width,
                child: Container(
                  width: Utils.mySize(context, 130, height: false),
                  height: Utils.mySize(context, 130, height: true),
                  decoration: BoxDecoration(
                      border:
                          Border.all(width: 5, color: const Color(0xffffffff)),
                      borderRadius: BorderRadius.circular(100),
                      shape: BoxShape.rectangle),
                )),
            Positioned(
                top: 85,
                right: .33 * MediaQuery.of(context).size.width,
                child: Container(
                  width: Utils.mySize(context, 140, height: false),
                  height: Utils.mySize(context, 140, height: true),
                  decoration: BoxDecoration(
                      border:
                          Border.all(width: 5, color: const Color(0xffDA55B5)),
                      borderRadius: BorderRadius.circular(100),
                      shape: BoxShape.rectangle),
                )),
                  Obx(
                    () {
                      return Positioned(
                top: 280,
                right: 15,
               
                child: Container(
                      width: Utils.mySize(context, 380, height: false),
                      height: Utils.mySize(context, 500, height: true),
                      decoration: BoxDecoration(
                        ),
                          child: ListView.builder(
                            itemCount:controller.MicRequests.length ,
                            itemBuilder:(ctx,inx){
                              return MicRequestCard(micRequest: controller.MicRequests[inx]!,);
                            } ),
                ));
                    }
                  ),

          ],
        ),
      ),
    );
  }
}
