import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../widgets/my_image.dart';
import '../style.dart';

class RoomImage extends GetView<RoomChatController> {
  const RoomImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 100,
        height: 100,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          gradient: profileImage,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
              gradient: const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Color(0xffF2B9EA),
                    Color(0xffD4BDF2),
                  ]),
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: MyImage(
                  height: 75,
                  width: 75,
                  // fit: BoxFit.contain,
                  path: controller?.room.value?.image,
                ).myImageProvider(),
              )),
        ));
  }
}
