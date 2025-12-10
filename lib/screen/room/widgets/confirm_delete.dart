import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConfirmDelete extends StatelessWidget {
  ConfirmDelete({Key? key}) : super(key: key);

  final RoomChatController roomChatController = Get.find<RoomChatController>();

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned(
            // height: 50,
            left: MediaQuery.of(context).size.width / 8,
            bottom: MediaQuery.of(context).size.height / 5,
            child: Container(
              height: MediaQuery.of(context).size.height / 4.9,
              width: MediaQuery.of(context).size.width / 1.3,

              decoration: BoxDecoration(
                boxShadow:  [ boxShadowPopUp ],
                borderRadius: BorderRadius.circular(23),
                gradient: const LinearGradient(colors: [
                  Color.fromRGBO(67, 16, 125, 1),
                  Color.fromRGBO(44, 11, 82, 1),
                ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              ),
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 40,
                    ),
                    Text(
                      textAlign: TextAlign.center,
                      style: text_style_vsmale_wieght,
                      'dear user'.tr,
                    ),
                    const SizedBox(height: 4,),
                    Text(
                      textAlign: TextAlign.center,
                      style: text_style_vsmale_wieght,
                      'confirm delete comments'.tr,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _elevatedButton(context, false),
                        _elevatedButton(context, true),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: MediaQuery.of(context).size.width / 2.3,
            bottom: MediaQuery.of(context).size.height / 2.7,
            child: Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                // border: Border.all(),
                color: Colors.white,
                borderRadius: BorderRadius.circular(100),
                image: const DecorationImage(
                  image: AssetImage('assets/rooms/delete-confirm.gif'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _elevatedButton(BuildContext context, bool ifYes) {
    return Container(
      width: MediaQuery.of(context).size.width / 3,
      height: MediaQuery.of(context).size.height / 24,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        shape: BoxShape.rectangle,
        border: Border.all(width: 1, color: Colors.white),
        gradient: LinearGradient(colors: [
          ifYes
              ? const Color.fromRGBO(12, 120, 10, 1)
              : const Color.fromRGBO(100, 0, 0, 1),
          ifYes
              ? const Color.fromRGBO(126, 175, 20, 1)
              : const Color.fromRGBO(218, 0, 0, 1),
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
        ),
        onPressed: () {
          ifYes
              ? {roomChatController.clearComments(), Get.back()}
              : Get.back();
        },
        child: Text(ifYes ? 'yes i am'.tr : 'no i am not'.tr),
      ),
    );
  }
}
