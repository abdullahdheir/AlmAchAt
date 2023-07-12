import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/screens/room_black_list.dart';
import 'package:alma_chat/screen/user_profile/create room/controller/create_room_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Repository/room_repo.dart';
import '../../../Service/util.dart';
import '../../../widgets/drop_down.dart';
import '../../../widgets/loading_screen.dart';
import '../../../widgets/my_image.dart';
import '../../../widgets/my_text_field.dart';
import '../controller/user_list_controller.dart';

class RoomSettings extends GetView<CreateRoomController> {
  const RoomSettings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isLoading.value
          ? Scaffold(
              body: LoadingScreen(
                message: 'loading'.tr,
                messageColor: Colors.black,
                backGroundColor: Colors.white,
              ),
            )
          : Scaffold(
              backgroundColor: const Color.fromARGB(210, 60, 9, 99),
              body: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height / 10,
                    ),
                    _widgetWithPadding(
                      _getFirstRow(context),
                    ),
                    _widgetWithPadding(
                      Text(
                        '${controller.room.value?.name}',
                        maxLines: 2,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _widgetWithPadding(
                      Text(
                        ':::::::::::::::::::::::::::: iD ٌRoom:  ${controller.room.value?.uID} ::::::::::::::::::::::::::::',
                        style: const TextStyle(
                          color: Color.fromRGBO(227, 113, 188, 1),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    _widgetWithPadding(
                      _fieldContainer(
                        _getNameField(context),
                      ),
                    ),
                    _widgetWithPadding(
                      _fieldContainer(
                        _getPinnedField(context),
                      ),
                    ),
                    _widgetWithPadding(
                      _fieldContainer(
                        _getWelcomeField(context),
                      ),
                    ),
                    _widgetWithPadding(
                      _fieldContainer(
                        Row(
                          children: [
                            SizedBox(
                              width: Get.width / 30,
                            ),
                            Text('choose type'.tr),
                            SizedBox(
                              width: Get.width / 20,
                            ),
                            Expanded(
                              child: _roomTypeDropDown(),
                            )
                          ],
                        ),
                      ),
                    ),
                    _widgetWithPadding(
                      _fieldContainer(
                        _getPasswordField(context),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _widgetWithPadding(
                      Container(
                        width: MediaQuery.of(context).size.width * 0.66,
                        height: MediaQuery.of(context).size.height * 0.034,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(56, 53, 161, 1),
                          borderRadius: BorderRadius.circular(
                            12,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black,
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'number of room mics'.tr,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _widgetWithPadding(
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              controller.selectedMics.value = 3;
                              controller.room.value!.mics =
                                  controller.selectedMics.value - 1;
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: controller.selectedMics.value == 3
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(
                                  20,
                                ),
                              ),
                              child: Image.asset(
                                'assets/images/3_mics.png',
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              controller.selectedMics.value = 9;
                              controller.room.value!.mics =
                                  controller.selectedMics.value - 1;
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: controller.selectedMics.value == 9
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(
                                  20,
                                ),
                              ),
                              child: Image.asset(
                                'assets/images/9_mics.png',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _widgetWithPadding(
                      Text(
                        'confirm changes'.tr,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.3,
                            height: MediaQuery.of(context).size.height * 0.038,
                            decoration: BoxDecoration(
                              color: const Color(0XFFF4A04D),
                              borderRadius: BorderRadius.circular(
                                12,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'cancel'.tr,
                                style: const TextStyle(
                                  color: Color(
                                    0XFF1C0D43,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            controller.saveChanges();

                            // if (controller.room.value!.mics == 3) {
                            //   controller.room.value!.mics = 2;
                            // }
                            // if (controller.room.value!.mics == 9) {
                            //   controller.room.value!.mics = 8;
                            // }
                            log("Room controller mics ${controller.room.value!.mics}, seleted mics ${controller.selectedMics}, previous mics ${controller.previousMicsCount}");
                            Utils.openLoadingDialog();
                            final result = await RoomRepository().updateRoom(
                              controller.room.value!,
                              controller.room.value!.id!,
                              controller.newImage.value,
                              controller.newBgImage.value,
                            );
                            Get.back();
                            result.fold((l) {
                              final appController = Get.find<AppController>();
                              if (appController.initialized) {
                                appController.client
                                    .emit('updateRoom', {'room_uid': l?.uID});
                              }
                              try {
                                final partyController =
                                    Get.find<PartyController>();
                                final roomChatController =
                                    Get.find<RoomChatController>();
                                if (partyController.initialized) {
                                  partyController.selectedRoom.value =
                                      partyController.selectedRoom.value
                                          ?.copyWith(
                                    name: l?.name,
                                    image: l?.image,
                                    status: l?.status,
                                    type: l?.type,
                                    mics: l?.mics,
                                    welcomeMessage: l?.welcomeMessage,
                                    pinnedMessage: l?.pinnedMessage,
                                    cover: l?.cover,
                                  );
                                  partyController.update();
                                }
                                if (roomChatController.initialized) {
                                  if ((controller.selectedMics.value - 1) !=
                                      controller.previousMicsCount.value) {
                                    roomChatController
                                        .updateRoomMics(l?.mics ?? 0);
                                  }
                                  roomChatController.resetEmptyMics();
                                  roomChatController.update();
                                }
                              // ignore: unused_catch_stack
                              } on Exception catch (_, stacktrace) {}

                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: Text(
                                        'success'.tr,
                                      ),
                                      content: Text(
                                        'updated successfully'.tr,
                                        textAlign: TextAlign.center,
                                      ),
                                      actions: [
                                        Center(
                                          child: TextButton(
                                            onPressed: () {
                                              Get.back();
                                              Get.back();
                                            },
                                            child: Text(
                                              'ok'.tr,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  });
                            }, (r) {
                              Utils.openSnackBar(title: r.message!);
                            });
                            log(controller.room.value?.toJson());
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.3,
                            height: MediaQuery.of(context).size.height * 0.038,
                            decoration: BoxDecoration(
                              color: const Color(0XFFF4A04D),
                              borderRadius: BorderRadius.circular(
                                12,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'save changes'.tr,
                                style: const TextStyle(
                                  color: Color(
                                    0XFF1C0D43,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  _fieldContainer(child) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Utils.iphoneSize(30, height: false),
      ),
      child: Container(
          width: Get.width,
          decoration: BoxDecoration(
              color: const Color(0xffe1dae7),
              borderRadius: BorderRadius.circular(11),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(0, 4),
                  spreadRadius: 2,
                  blurRadius: 30,
                )
              ]),
          child: child),
    );
  }

  _roomTypeDropDown() {
    List<DropdownMenuItem<String>> items = controller.appController.allRoomTypes
        .getRange(1, 3)
        .map(
          (element) => DropdownMenuItem(
            value: element!.id!.toString(),
            child: Row(
              children: [
                Get.locale == const Locale('ar')
                    ? Text(element.nameAr!)
                    : Text(element.nameEn!)
              ],
            ),
          ),
        )
        .toList();
    return DropDownList(
      items: items,
      hint: 'room type'.tr,
      value: controller.selectedRoomTypeId.toString(),
      onChanged: ((value) {
        controller.selectRoomType(value);
      }),
    );
  }

  _widgetWithPadding(Widget child) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8,
      ),
      child: child,
    );
  }

  _getFirstRow(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          height: 100,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(
                height: 15,
              ),
              Text(
                'room settings'.tr,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              GestureDetector(
                onTap: () {
                  UserListController userListCont =
                      Get.find<UserListController>();
                  userListCont.loadingBlocked.value = true;
                  userListCont.getBlockedUsers();
                  Get.to(() => const RoomBlackListScreen());
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      'assets/images/block.png',
                      width: 15,
                    ),
                    Text(
                      'block list'.tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  50,
                ),
                color: Colors.purple.withOpacity(0.4),
              ),
              width: MediaQuery.of(context).size.width * 0.38,
              height: MediaQuery.of(context).size.height * 0.195,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.275,
              height: MediaQuery.of(context).size.height * 0.165,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  45,
                ),
                child: MyImage(
                  path: controller.room.value?.image,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 100,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(
                height: 15,
              ),
              Text(
                'room settings'.tr,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(
                    'assets/images/close.png',
                    width: 15,
                  ),
                  Text(
                    'close'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  _getNameField(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          width: Get.width / 1.4,
          // height: Get.height / 17.8,
          child: controller.editRoomName.value
              ? MyTextField(
                  submittedFun: (_) {
                    controller.editRoomName.value = false;
                  },
                  hint: 'room name'.tr,
                  cont: controller.nameController,
                  textInputType: TextInputType.text,
                  width: Get.width / 2,
                  height: Get.height,
                )
              : Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    style: text_style_vsmall_black.copyWith(
                        fontSize: 13, height: 1.5),
                    controller.nameController.text.isEmpty
                        ? (controller.room.value?.name ?? 'edit name'.tr)
                        : controller.nameController.text,
                  ),
                ),
        ),
        GestureDetector(
          onTap: () {
            controller.editRoomName.value = !controller.editRoomName.value;
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(image: AssetImage('assets/homecats/editBio.png')),
              const SizedBox(
                height: 10,
              ),
              Text(
                  style: text_style_vsmall_black.copyWith(fontSize: 7),
                  'edit text'.tr),
            ],
          ),
        ),
      ],
    );
  }

  _getPinnedField(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          width: Get.width / 1.4,
          // height: Get.height / 17.8,
          child: controller.editRoomPinned.value
              ? MyTextField(
                  submittedFun: (_) {
                    controller.editRoomPinned.value = false;
                  },
                  hint: 'pinned message'.tr,
                  cont: controller.pinnedMessageController,
                  textInputType: TextInputType.text,
                  width: Get.width / 2,
                  height: Get.height,
                )
              : Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    style: text_style_vsmall_black.copyWith(
                        fontSize: 13, height: 1.5),
                    controller.pinnedMessageController.text.isEmpty
                        ? (controller.room.value?.pinnedMessage ??
                            'edit pinned message'.tr)
                        : controller.pinnedMessageController.text,
                  ),
                ),
        ),
        GestureDetector(
          onTap: () {
            controller.editRoomPinned.value = !controller.editRoomPinned.value;
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(image: AssetImage('assets/homecats/editBio.png')),
              const SizedBox(
                height: 10,
              ),
              Text(
                  style: text_style_vsmall_black.copyWith(fontSize: 7),
                  'edit text'.tr),
            ],
          ),
        ),
      ],
    );
  }

  _getWelcomeField(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          width: Get.width / 1.4,
          // height: Get.height / 17.8,
          child: controller.editRoomWelcome.value
              ? MyTextField(
                  submittedFun: (_) {
                    controller.editRoomWelcome.value = false;
                  },
                  hint: 'welcome message'.tr,
                  cont: controller.welcomeMessageController,
                  textInputType: TextInputType.text,
                  width: Get.width / 2,
                  height: Get.height,
                )
              : Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    style: text_style_vsmall_black.copyWith(
                        fontSize: 13, height: 1.5),
                    controller.welcomeMessageController.text.isEmpty
                        ? (controller.room.value?.welcomeMessage ??
                            'edit welcome message'.tr)
                        : controller.welcomeMessageController.text,
                  ),
                ),
        ),
        GestureDetector(
          onTap: () {
            controller.editRoomWelcome.value =
                !controller.editRoomWelcome.value;
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(image: AssetImage('assets/homecats/editBio.png')),
              const SizedBox(
                height: 10,
              ),
              Text(
                  style: text_style_vsmall_black.copyWith(fontSize: 7),
                  'edit text'.tr),
            ],
          ),
        ),
      ],
    );
  }

  _getPasswordField(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          width: Get.width / 1.4,
          // height: Get.height / 17.8,
          child: controller.editRoomPassword.value
              ? MyTextField(
                  submittedFun: (_) {
                    controller.editRoomPassword.value = false;
                  },
                  hint: 'room password'.tr,
                  cont: controller.passwordController,
                  textInputType: TextInputType.text,
                  width: Get.width / 2,
                  height: Get.height,
                )
              : Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    style: text_style_vsmall_black.copyWith(
                        fontSize: 13, height: 1.5),
                    controller.passwordController.text.isEmpty
                        ? ('edit password'.tr)
                        : controller.passwordController.text,
                  ),
                ),
        ),
        GestureDetector(
          onTap: () {
            controller.editRoomPassword.value =
                !controller.editRoomPassword.value;
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(image: AssetImage('assets/homecats/editBio.png')),
              const SizedBox(
                height: 10,
              ),
              Text(
                  style: text_style_vsmall_black.copyWith(fontSize: 7),
                  'edit text'.tr),
            ],
          ),
        ),
      ],
    );
  }
}
