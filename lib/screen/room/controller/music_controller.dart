import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class MusicController extends GetxController {
  final Rx<File> music = File('').obs;
  final RxBool _isInitilized = false.obs;
  final appController = Get.find<AppController>();
  late StreamSubscription subscription;

  chooseFile() async {
    bool granted = false;
    if (await Permission.storage.status.isGranted) {
      granted = true;
    } else {
      if (await Permission.storage.request().isGranted) {
        granted = true;
      }
    }
    if (granted) {
      final picked = await FilePicker.platform.pickFiles();
      if (picked != null) {
        music.value = File(picked.files.single.path!);

        _isInitilized.value = true;
        return true;
      }
    }
    return false;
  }

  startTransfer(RTCDataChannel channel) async {
    music.value.openRead().listen((event) async {
      log('transferring music');

      const chunkSize = 4096; // Adjust the chunk size as per your preference

      int bytesRead = 0;

      while (bytesRead < event.length) {
        final remainingBytes = event.length - bytesRead;
        final bytesToRead =
            remainingBytes > chunkSize ? chunkSize : remainingBytes;

        final chunk = Uint8List.fromList(
            event.sublist(bytesRead, bytesRead + bytesToRead));
        await channel.send(RTCDataChannelMessage.fromBinary(chunk));

        bytesRead += bytesToRead;
      }
    });
  }

  // startTransfer(RTCDataChannel channel) async {
  //   music.value.openRead().listen((event) async {
  //     log('transfering music');
  //     await channel
  //         .send(RTCDataChannelMessage.fromBinary(Uint8List.fromList(event)));
  //   });
  // }
}
