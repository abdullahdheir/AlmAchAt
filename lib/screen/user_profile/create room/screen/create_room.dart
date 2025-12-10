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
import '../../../../widgets/my_elevated_btn.dart';
import '../../widgets/subscription_dialog.dart';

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
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Stack(
                                    children: [
                                      _editProfileBar(),
                                      Positioned(
                                        left: 170,
                                        bottom: 2,
                                        child: Container(
                                          height: Get.height / 11.9,
                                          width: Get.width / 7,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.3),
                                                spreadRadius: 3,
                                                blurRadius: 5,
                                                offset: Offset(0, 3),
                                              ),
                                            ],
                                          ),
                                          child: Center(
                                            child: Container(
                                              height: Get.height / 13.9,
                                              width: Get.width / 7.9,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: controller
                                                          .hasFileImage.value
                                                      ? FileImage(
                                                          File(controller
                                                              .image.value!),
                                                        )
                                                      : MyImage(
                                                          path: controller
                                                              .image.value,
                                                          defaultPath:
                                                              controller
                                                                  .image.value,
                                                        ).myImageProvider(),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 160,
                                        bottom: 0,
                                        child: GestureDetector(
                                          onTap: () async {
                                            final image = await _pickImage();
                                            if (image != null) {
                                              controller.room.value!.image =
                                                  image;
                                                  controller.newImage.value=true;
                                            }
                                          },
                                          child: Column(
                                            children: [
                                              Container(
                                                height: 25,
                                                width: 25,
                                                decoration: BoxDecoration(
                                                  // color: controller.editedProfileImage.value
                                                  //     ? Colors.green
                                                  color: Colors.purple,
                                                  borderRadius:
                                                      BorderRadius.circular(25),
                                                  image: const DecorationImage(
                                                    image: AssetImage(
                                                        'assets/homecats/camera-profile.png'),
                                                  ),
                                                ),
                                                //child: Icon(Icons.photo_camera_back_sharp,color: Colors.white,size: 15,),
                                              ),
                                              const SizedBox(
                                                height: 3,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  )),
                              const SizedBox(
                                height: 30,
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              /* Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [

                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 3.7,
                                    child: ListTile(
                                      title: const Text(
                                        '6',
                                      ),
                                      leading: Radio(
                                        activeColor: const Color(0XFF9f44d3),
                                        value: 6,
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
                                        '9',
                                      ),
                                      leading: Radio(
                                        activeColor: const Color(0XFF9f44d3),
                                        value: 9,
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
                                   SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 2.7,
                                    child: ListTile(

                                      title: const Text(

                                        '15',
                                        style: TextStyle(),
                                      ),
                                      leading: Radio(
                                        activeColor: const Color(0XFF9f44d3),
                                        value: 15,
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
                              ),*/

                              const SizedBox(
                                height: 5,
                              ),
                              /*  Row(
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
                              ),*/
                              Container(
                                width: 384,
                                height:
                                    MediaQuery.of(context).size.height * 0.09,
                                decoration: ShapeDecoration(
                                  color: Color(0xFFF5E9F8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                child: TextField(
                                  onChanged: (value) {
                                    controller.room.value!.name =
                                        controller.nameController.text;
                                  },
                                  textInputAction: TextInputAction.next,
                                  controller: controller.nameController,
                                  keyboardType: TextInputType.name,
                                  cursorColor: const Color(0XFF9f44d3),
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 15,
                                      horizontal: 20,
                                    ),
                                    labelText: 'room name'.tr,
                                    labelStyle:
                                        const TextStyle(color: Colors.black),
                                    border: InputBorder.none,
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide:
                                          BorderSide(color: Colors.purple),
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
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                width: 384,
                                height:
                                    MediaQuery.of(context).size.height * 0.09,
                                decoration: ShapeDecoration(
                                  color: Color(0xFFF5E9F8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                child: TextField(
                                  onChanged: (value) {
                                    controller.room.value!.pinnedMessage =
                                        controller.pinnedMessageController.text;
                                  },
                                  textInputAction: TextInputAction.next,
                                  controller:
                                      controller.pinnedMessageController,
                                  keyboardType: TextInputType.name,
                                  cursorColor: const Color(0XFF9f44d3),
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 15,
                                      horizontal: 20,
                                    ),
                                    labelText: 'pinned message'.tr,
                                    labelStyle:
                                        const TextStyle(color: Colors.black),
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
                                    border: InputBorder.none,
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
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                width: 384,
                                height:
                                    MediaQuery.of(context).size.height * 0.08,
                                decoration: ShapeDecoration(
                                  color: Color(0xFFF5E9F8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      "choose type".tr,
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Container(
                                      color: Colors.transparent,
                                      child: GetBuilder(
                                        builder: ((CreateRoomController
                                                controller) =>
                                            _roomTypeDropDown()),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                width: 384,
                                height:
                                    MediaQuery.of(context).size.height * 0.14,
                                decoration: ShapeDecoration(
                                  color: Color(0xFFF5E9F8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(right: 8, top: 5),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 161,
                                        height: 37,
                                        child: Text(
                                          'welcome message'.tr,
                                          textAlign: TextAlign.right,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 362,
                                        height: 66,
                                        decoration: ShapeDecoration(
                                          color: Color(0xFFFFFEFF),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                        ),
                                        child: TextField(
                                          onChanged: (value) {
                                            if (value.length <= 100) {
                                              controller.room.value!
                                                      .welcomeMessage =
                                                  controller
                                                      .welcomeMessageController
                                                      .text;
                                            } else {}
                                          },
                                          textInputAction: TextInputAction.next,
                                          controller: controller
                                              .welcomeMessageController,
                                          keyboardType: TextInputType.name,
                                          cursorColor: const Color(0XFFfffff),
                                          maxLength: 100,
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                15,
                                              ),
                                              borderSide: const BorderSide(
                                                color: Colors.red,
                                              ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                15,
                                              ),
                                              borderSide: const BorderSide(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                width: 383,
                                height:
                                    MediaQuery.of(context).size.height * 0.08,
                                decoration: ShapeDecoration(
                                  color: Color(0xFFF5E9F8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(width: 9),
                                    Text(
                                      'number of mics:'.tr,
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.black),
                                      textDirection: TextDirection.ltr,
                                    ),
                                    SizedBox(width: 9),
                                    _buildSelectableRadioButton(6),
                                    SizedBox(width: 9),
                                    _buildSelectableRadioButton(9),
                                    SizedBox(width: 9),
                                    _buildSelectableRadioButton(15),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                width: 384,
                                height:
                                    MediaQuery.of(context).size.height * 0.08,
                                decoration: ShapeDecoration(
                                  color: Color(0xFFF5E9F8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(right: 8, top: 5),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'password'.tr,
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Text(
                                            'خاصةبـ VIP4 | فما فوق',
                                            style: TextStyle(
                                              color: Color(0xFFFF0000),
                                              fontSize: 11,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w600,
                                              height: 1.23,
                                            ),
                                          ),
                                          Text(
                                            'مكونة من اربعة ارقام',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 9,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w400,
                                              height: 1.23,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 16,
                                      ),
                                      Container(
                                        width: 180,
                                        height: 45,
                                        decoration: ShapeDecoration(
                                          color: Color(0xFFFFFEFF),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                        ),
                                        child: TextField(
                                          onChanged: (value) {
                                            controller.room.value!.password =
                                                controller
                                                    .passwordController.text;
                                          },
                                          textInputAction: TextInputAction.next,
                                          controller:
                                              controller.passwordController,
                                          keyboardType:
                                              TextInputType.visiblePassword,
                                          cursorColor: const Color(0XFF9f44d3),
                                          maxLength: 4,
                                          textAlign: TextAlign.center,
                                          decoration: InputDecoration(
                                            counterText: '',
                                            border: InputBorder.none,
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                15,
                                              ),
                                              borderSide: const BorderSide(
                                                color: Colors.red,
                                              ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                15,
                                              ),
                                              borderSide: const BorderSide(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 12,
                              ),

                              /*TextField(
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
                              ),*/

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
                              MyElevatedButton(
                                onPressed: () {
                                  Get.dialog(const SubscriptionDialog());
                                },
                                borderRadius: BorderRadius.circular(15),
                                color: Color.fromARGB(255, 233, 189, 58),
                                child: const Text("اختيار باقة لكلمة المرور"),
                              ),
                              Container(
                                  width: 365.93,
                                  height: 48.79,
                                  decoration: ShapeDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment(0.00, -1.00),
                                      end: Alignment(0, 1),
                                      colors: [
                                        Color(0xFF802AB4),
                                        Color(0xFFA12AB4)
                                      ],
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(11),
                                    ),
                                  ),
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      foregroundColor: Colors.white, backgroundColor: Colors.transparent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      elevation: 2, // ا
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
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  )),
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
                  color: Colors.purple,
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
                                  onTap: ()async {
                                    final image = await _pickImage();
                                            if (image != null) {
                                              controller.room.value!.cover =
                                                  image;
                                                  controller.newBgImage.value=true;
                                            }
                                  },
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          // color: controller.editedProfileImage.value
                                          //     ? Colors.green
                                          color: Colors.purple,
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
                                      /*Text(
                                          style:
                                              text_style_vsmall_black.copyWith(
                                                  fontSize: 7,
                                                  color: Colors.red),
                                          'change room bg'.tr),*/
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

  Future<String?> _pickImage() async {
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
      return pickedFile.path;
    }
    return null;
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

  Widget _buildSelectableRadioButton(int value) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          controller.selectedMics.value = value;
          controller.room.value!.mics = controller.selectedMics.value - 1;
        },
        child: Container(
          width: 70,
          height: 48,
          decoration: ShapeDecoration(
            color: controller.selectedMics.value == value
                ? Colors.purple
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (controller.selectedMics.value == value)
                Padding(
                  padding: const EdgeInsets.only(right: 55, top: 5),
                  child: Icon(
                    Icons.check_circle,
                    size: 12,
                    color: Colors.white,
                  ),
                )
              else
                SizedBox(height: 15),
              SizedBox(width: 9),
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '$value\n',
                        style: TextStyle(
                          color: controller.selectedMics.value == value
                              ? Colors.white
                              : Colors.black,
                          fontSize: 18,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                          height: 0.70,
                        ),
                      ),
                      TextSpan(
                        text: 'مقاعد',
                        style: TextStyle(
                          color: controller.selectedMics.value == value
                              ? Colors.white
                              : Colors.black,
                          fontSize: 14,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w400,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
