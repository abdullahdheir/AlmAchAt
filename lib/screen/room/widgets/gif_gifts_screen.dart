import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter/svgaplayer_flutter.dart';
import '../controller/gifts_room_controller.dart';

class GifGiftsScreen extends GetView<GiftsRoomController> {
  const GifGiftsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.activeGift.value.isNotEmpty
          ? IgnorePointer(
              ignoring: true,
              child: Container(
                width: Get.width,
                alignment: Alignment.bottomCenter,
                child: SVGAImage(
                  controller.animationController,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  preferredSize: Size.fromWidth(Get.width),
                ),
              ),
            )
          : const SizedBox(),
    );
  }
}
