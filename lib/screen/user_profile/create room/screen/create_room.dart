import 'dart:io';

import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/user_profile/create room/controller/create_room_controller.dart';
import 'package:alma_chat/widgets/loading_screen.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../Model/room.dart';
import '../../../../Service/Debug/print.dart';
import '../../../../Service/util.dart';

class CreateRoom extends GetView<CreateRoomController> {
  const CreateRoom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return controller.isLoading.value
            ? Scaffold(
                body: LoadingScreen(
                  backGroundColor: Colors.transparent,
                  messageColor: Colors.black87,
                  message: 'loading'.tr,
                ),
              )
            : Scaffold(
                body: Column(
                  children: [
                    _editProfileBar(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        _pickImage();
                                      },
                                      child: Column(
                                        children: [
                                          Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                              // color: controller.editedProfileImage.value
                                              //     ? Colors.green
                                              color: Colors.red,
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              image: const DecorationImage(
                                                image: AssetImage(
                                                    'assets/homecats/camera-profile.png'),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 3,
                                          ),
                                          Text(
                                              style: text_style_vsmall_black
                                                  .copyWith(fontSize: 7),
                                              'change room image'.tr),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: Get.height / 11.9,
                                      width: Get.width / 5.9,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: controller.hasFileImage.value
                                              ? FileImage(
                                                  File(controller.image.value!),
                                                )
                                              : MyImage(
                                                  path: controller.image.value,
                                                  defaultPath:
                                                      controller.image.value,
                                                ).myImageProvider(),
                                        ),
                                      ),
                                    ),
                                    //ProfileImageWithGifFrame(),
                                    // SizedBox(
                                    //   width: Get.width / 4.6,
                                    // ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.08,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      15,
                                    ),
                                  ),
                                  gradient: LinearGradient(
                                      colors: [
                                        Color(
                                          0XFF9f44d3,
                                        ),
                                        Colors.white,
                                      ],
                                      end: Alignment.bottomLeft,
                                      begin: Alignment.topRight),
                                  color: Color(
                                    0XFF9f44d3,
                                  ),
                                ),
                                //width: MediaQuery.of(context).size.width / 1.05,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      "choose type".tr,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                    ),
                                    SizedBox(
                                      // height: 40,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.06,
                                      width: MediaQuery.of(context).size.width *
                                          0.48,
                                      child: GetBuilder(
                                        builder: ((CreateRoomController
                                                controller) =>
                                            _roomTypeDropDown()),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'number of mics:'.tr,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textDirection: TextDirection.ltr,
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 3.7,
                                    child: ListTile(
                                      title: const Text(
                                        '9',
                                      ),
                                      leading: Radio(
                                        activeColor: const Color(0XFF9f44d3),
                                        value: 9,
                                        groupValue:
                                            controller.selectedMics.value,
                                        onChanged: (x) {
                                          controller.selectedMics.value =
                                              x as int;
                                          controller.room.value!.mics =
                                              controller.selectedMics.value - 1;
                                          log(controller.room.value!.mics);
                                        },
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 3.7,
                                    child: ListTile(
                                      title: const Text(
                                        '3',
                                      ),
                                      leading: Radio(
                                        activeColor: const Color(0XFF9f44d3),
                                        value: 3,
                                        groupValue:
                                            controller.selectedMics.value,
                                        onChanged: (value) {
                                          controller.selectedMics.value =
                                              value as int;
                                          controller.room.value!.mics =
                                              controller.selectedMics.value - 1;
                                          log(controller.room.value!.mics);
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Live:'.tr,
                                  ),
                                  Switch(
                                    activeColor: const Color(0XFF9f44d3),
                                    value: controller.isLive.value,
                                    onChanged: (val) {
                                      controller.isLive.value = val;
                                      controller.room.value?.live =
                                          (val == true ? 1 : 0);
                                    },
                                  ),
                                ],
                              ),
                              TextField(
                                onChanged: (value) {
                                  controller.room.value!.name =
                                      controller.nameController.text;
                                },
                                textInputAction: TextInputAction.next,
                                controller: controller.nameController,
                                keyboardType: TextInputType.name,
                                cursorColor: const Color(0XFF9f44d3),
                                decoration: InputDecoration(
                                  labelText: 'room name'.tr,
                                  labelStyle:
                                      const TextStyle(color: Colors.black54),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              TextField(
                                onChanged: (value) {
                                  controller.room.value!.pinnedMessage =
                                      controller.pinnedMessageController.text;
                                },
                                textInputAction: TextInputAction.next,
                                controller: controller.pinnedMessageController,
                                keyboardType: TextInputType.name,
                                cursorColor: const Color(0XFF9f44d3),
                                decoration: InputDecoration(
                                  labelText: 'pinned message'.tr,
                                  labelStyle:
                                      const TextStyle(color: Colors.black54),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              TextField(
                                onChanged: (value) {
                                  controller.room.value!.welcomeMessage =
                                      controller.welcomeMessageController.text;
                                },
                                textInputAction: TextInputAction.next,
                                controller: controller.welcomeMessageController,
                                keyboardType: TextInputType.name,
                                cursorColor: const Color(0XFF9f44d3),
                                decoration: InputDecoration(
                                  labelText: 'welcome message'.tr,
                                  labelStyle:
                                      const TextStyle(color: Colors.black54),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              TextField(
                                onChanged: (value) {
                                  controller.room.value!.password =
                                      controller.passwordController.text;
                                },
                                controller: controller.passwordController,
                                keyboardType: TextInputType.visiblePassword,
                                cursorColor: const Color(0XFF9f44d3),
                                decoration: InputDecoration(
                                  labelText: 'password'.tr,
                                  labelStyle:
                                      const TextStyle(color: Colors.black54),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Color(0XFF9f44d3),
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      15,
                                    ),
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              // InkWell(
                              //   onTap: () {},
                              //   child: Row(
                              //     children: [
                              //       Checkbox(
                              //           activeColor: const Color(
                              //             0XFF9f44d3,
                              //           ),
                              //           value: controller.agreed.value,
                              //           onChanged: (val) {
                              //             if (controller.agreed.value == true) {
                              //               controller.agreed.value = false;
                              //             } else {
                              //               controller.validate();
                              //             }
                              //           }),
                              //       Expanded(
                              //         child: Text(
                              //           textAlign: Get.locale == const Locale('ar') ? TextAlign.right : TextAlign.left,
                              //           maxLines: 2,
                              //           softWrap: true,
                              //           overflow: TextOverflow.ellipsis,
                              //           "confirm data".tr,
                              //         ),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  // backgroundColor: const Color(
                                  //   0XFF9f44d3,
                                  // ),
                                  backgroundColor: const Color(
                                    0XFF9f44d3,
                                  ),
                                ),
                                onPressed: () async {
                                  if (controller.room.value!.mics == 3) {
                                    controller.room.value!.mics = 2;
                                  }
                                  if (controller.room.value!.mics == 9) {
                                    controller.room.value!.mics = 8;
                                  }
                                  if (controller.isUpdateRoom) {
                                    await controller.updateRoom();
                                  } else {
                                    await controller.createRoom();
                                  }
                                },
                                child: Text(
                                  controller.isUpdateRoom
                                      ? 'Update room'.tr
                                      : 'Create room'.tr,
                                ),
                              ),
                              Visibility(
                                visible: controller.isUpdateRoom,
                                child: ElevatedButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: Text(
                                            'Delete room'.tr,
                                          ),
                                          content: Text(
                                            'confirm delete'.tr,
                                            textAlign: TextAlign.center,
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () async {
                                                final result =
                                                    await RoomRepository()
                                                        .deleteRoom(controller
                                                            .room.value!.id!);
                                                result.fold(
                                                  (l) {
                                                    controller.homeController
                                                        .hasRoom.value = false;
                                                    controller.homeController
                                                        .myRoom.value = Room();
                                                    Get.back();
                                                    Get.back();
                                                  },
                                                  (r) {
                                                    Utils.openSnackBar(
                                                        title: r.message!);
                                                  },
                                                );
                                              },
                                              child: Text(
                                                'Yes'.tr,
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Get.back();
                                              },
                                              child: Text(
                                                'No'.tr,
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    // backgroundColor: Colors.red,
                                    backgroundColor: Colors.red,
                                  ),
                                  child: Text(
                                    'Delete this room'.tr,
                                    style: const TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
      },
    );
  }

  _editProfileBar() {
    return Container(
      height: Get.height / 3.3,
      width: Get.width,
      color: Colors.white24,
      child: Stack(
        children: [
          Column(
            children: [
              Container(
                height: Get.height / 3.5,
                width: Get.width,
                padding: const EdgeInsets.only(
                  bottom: 6,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(
                      35,
                    ),
                    bottomLeft: Radius.circular(
                      35,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black38,
                      blurRadius: 3,
                      spreadRadius: 2,
                      offset: Offset(
                        0,
                        2,
                      ),
                    ),
                  ],
                ),
                child: Obx(
                  () => Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(
                          35,
                        ),
                        bottomLeft: Radius.circular(
                          35,
                        ),
                      ),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        opacity: 0.6,

                        ///TODO: edit to take chosen bg from bag (chosen)
                        image: controller.hasFileBgImage.value
                            ? FileImage(
                                File(controller.bgCover.value!),
                              )
                            : MyImage(
                                path: controller.bgCover.value,
                                defaultPath: controller.bgCover.value,
                              ).myImageProvider(),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 15),
                                child: GestureDetector(
                                  onTap: () {
                                    _pickBgImage();
                                  },
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          // color: controller.editedProfileImage.value
                                          //     ? Colors.green
                                          color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          image: const DecorationImage(
                                            image: AssetImage(
                                                'assets/homecats/camera-profile.png'),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      Text(
                                          style:
                                              text_style_vsmall_black.copyWith(
                                                  fontSize: 7,
                                                  color: Colors.red),
                                          'change room bg'.tr),
                                      const SizedBox(
                                        width: 3,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                    left: Utils.iphoneSize(80, height: false)),
                                child: Text(
                                    style: text_style_vsmale_wieght,
                                    'room info'.tr),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  _pickImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      controller.image.value = pickedFile.path;
      log("Image ${pickedFile.path}");
      controller.hasFileImage.value = true;
      controller.newImage.value = true;
    }
  }

  _pickBgImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      controller.bgCover.value = pickedFile.path;
      controller.hasFileBgImage.value = true;
      controller.newBgImage.value = true;
    }
  }

  _roomTypeDropDown() {
    return DropdownButton2(
      customButton: Container(
        padding: const EdgeInsets.all(
          5,
        ),
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          color: grey,
          borderRadius: const BorderRadius.all(
            Radius.circular(
              10,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset("assets/homecats/song.png"),
            const SizedBox(
              width: 10,
            ),
            Obx(
              () => Text(
                Get.locale == const Locale('ar')
                    ? controller.selectedRoomType.value?.nameAr ??
                        'room type'.tr
                    : controller.selectedRoomType.value?.nameEn ??
                        'room type'.tr,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
      dropdownFullScreen: false,
      alignment: Alignment.centerRight,
      isDense: true,
      dropdownDecoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      buttonDecoration: BoxDecoration(
          border: Border.all(
            color: Colors.transparent,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(
              90,
            ),
          ),
          color: Colors.transparent),
      barrierColor: Colors.transparent,
      items: controller.allRoomTypes.getRange(1, 3).map(
        (item) {
          return DropdownMenuItem<String>(
            value: item!.id!.toString(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  "assets/homecats/song.png",
                ),
                const SizedBox(
                  width: 10,
                ),
                Get.locale == const Locale('ar')
                    ? Text(
                        item.nameAr!.toString(),
                        textScaleFactor: 0.8,
                        style: const TextStyle(
                          fontSize: 14,
                        ),
                      )
                    : Text(
                        item.nameEn!.toString(),
                        textScaleFactor: 0.8,
                        style: const TextStyle(
                          fontSize: 14,
                        ),
                      ),
              ],
            ),
          );
        },
      ).toList(),
      hint: Text('room type'.tr),
      value: controller.selectedRoomTypeId.toString(),
      onChanged: (value) {
        controller.selectRoomType(value);
      },
      buttonHeight: 40,
      buttonWidth: 140,
      itemHeight: 40,
    );
  }
}
