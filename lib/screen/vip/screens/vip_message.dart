import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VipMessage extends StatelessWidget {
  VipMessage({Key? key}) : super(key: key);

  final RoomChatController roomChatController = Get.find<RoomChatController>();

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned(
            // height: 50,
            left: MediaQuery.of(context).size.width / 10,
            bottom: MediaQuery.of(context).size.height / 5,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(23),
                // border: Border.all(width: 15.0),
                gradient: const LinearGradient(colors: [
                  Color.fromRGBO(246, 211, 101, 1),
                  Color.fromRGBO(253, 160, 133, 1),
                ], begin: Alignment.centerLeft, end: Alignment.centerRight),
              ),
              child: Container(
                height: MediaQuery.of(context).size.height / 3.8,
                width: MediaQuery.of(context).size.width / 1.3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(23),
                  color: const Color.fromRGBO(217, 217, 217, 0.65),
                ),
                child: Center(
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        style: text_style_vsmale_wieght.copyWith(
                            color: const Color.fromRGBO(73, 18, 2, 1),
                            fontWeight: FontWeight.w700),
                        'عزيزي المستخدم'.tr,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        style: text_style_vsmale_wieght.copyWith(
                            color: const Color.fromRGBO(73, 18, 2, 1),
                            fontSize: 12,fontWeight: FontWeight.w500),
                        'يجب أن تكون في مستوى VIP لتتمكن من إرسال الصور'.tr,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _elevatedButton(context),
                        ],
                      ),
                      const SizedBox(height: 5,),
                      Text(
                        style: text_style_vsmall_black.copyWith(
                            color: Colors.red,
                           ),
                          'مستوى Vip يتمتع بالعديد من المميزات الخاصة'.tr
                      ),
                      const SizedBox(height: 20,),
                      GestureDetector(
                        onTap: (){
                          //TODO add outside link to get more info
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.info_outline),
                            const SizedBox(width:3),
                            Text(
                                style:text_style_vsmall_black,
                                'احصل على المزيد من المعلومات'.tr),
                          ],
                        ),
                      )

                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: MediaQuery.of(context).size.width / 10,
            bottom: MediaQuery.of(context).size.height / 2.4,
            child: Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                // border: Border.all(),
                // color: Colors.white,
                borderRadius: BorderRadius.circular(100),
                // image: const DecorationImage(
                //   image: AssetImage('assets/rooms/delete-confirm.gif'),
                // ),
              ),
              child: GestureDetector(
                onTap: Get.back,
                child: const Icon(size: 15, color: Colors.red, Icons.close),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _elevatedButton(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 3,
      height: MediaQuery.of(context).size.height / 24,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        shape: BoxShape.rectangle,
        gradient: const LinearGradient(colors: [
          Color.fromRGBO(253, 216, 25, 1),
          Color.fromRGBO(232, 5, 5, 1),
        ], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
        ),
        onPressed: () {
          Get.back();
        },
        child: Text('حسناً'.tr),
      ),
    );
  }
}
