
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
//  "حجز المقعد\n Seat reservation"
//"assets/images/armchair.gif"
/*
 ListView.builder(
                            itemCount:controller.MicRequests.length ,
                            itemBuilder:(ctx,inx){
                              return MicRequestCard(micRequest: controller.MicRequests[inx]!,);
                            } )

*/
import '../../../widgets/room_sub_content.dart';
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
      body:RommContectPage(
        childToRight: 15,
        childToTop: 280,
        lable: "حجز المقعد\n Seat reservation",
        imgPath: "assets/images/armchair.gif",
        child: Obx(
           () {
            return ListView.builder(
                                itemCount:controller.MicRequests.length ,
                                itemBuilder:(ctx,inx){
                                  return MicRequestCard(micRequest: controller.MicRequests[inx]!,);
                                } );
          }
        ),
      ) ,
    );
  }
}
