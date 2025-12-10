import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/room_chat_controller.dart';

// ignore: use_key_in_widget_constructors
class GifEntranceScreen extends GetView<RoomChatController> {

  @override
  Widget build(BuildContext context) {
    // controller.getNextGiftGif();
    return Obx(
      () => controller.entranceGifs.isNotEmpty
          ? IgnorePointer(
              ignoring: true,
              child: Container(
                alignment: Alignment.center,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.entranceGifs.length,
                  itemBuilder: (context, index) {
                    return Align(
                      alignment: Alignment.center,
                      child: CachedNetworkImage(
                        width: Get.width,
                        fit: BoxFit.contain,
                        progressIndicatorBuilder: (context, url, progress) =>
                            Center(
                          child: CircularProgressIndicator(
                            value: progress.progress,
                          ),
                        ),
                        imageUrl: controller.entranceGifs[0],
                      ),
                    );
                  },
                ),
              ),
            )
          : Container(),
    );
  }
}
