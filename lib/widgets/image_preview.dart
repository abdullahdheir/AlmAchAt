import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

showImageView(String path) {
  return Get.dialog(Dialog(
      backgroundColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 30,
            width: 30,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              splashRadius: 10,
              padding: EdgeInsets.zero,
              iconSize: 30,
              icon: const Icon(
                Icons.close,
                color: Colors.white,
              ),
              onPressed: () {
                Get.back();
              },
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Flexible(
            child: PhotoView(
                tightMode: true,
                backgroundDecoration:
                    const BoxDecoration(color: Colors.transparent),
                imageProvider: NetworkImage(path)),
          ),
        ],
      )));
}
