import 'dart:io';

import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:alma_chat/screen/user_profile/styles.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../Service/util.dart';
import '../../../../widgets/drop_down.dart';
import '../../../../widgets/my_elevated_btn.dart';
import '../../../../widgets/my_image.dart';
import '../../../../widgets/my_text_field.dart';
import '../../../home/controller/bottom_bar_controller.dart';

class EditProfile extends GetView<ProfileController> {
  EditProfile({Key? key}) : super(key: key);

  final bottomController = Get.find<BottomController>();

  @override
  Widget build(BuildContext context) {
    String bioHint = 'bio'.tr;
    String nickNameHint = 'nickname'.tr;
    String firstNameHint = 'firstname'.tr;
    String lastNameHint = 'lastname'.tr;

    return Obx(() {
      return WillPopScope(
        onWillPop: () async {
          if (bottomController.selectedIndex.value == 5) {
            bottomController.selectedIndex.value = 1;
            return false;
          } else {
            return true;
          }
        },
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                _editProfileBar(),
                SizedBox(
                  height: Get.height / 80,
                ),
                SizedBox(
                  height: Get.height / 2.4,
                  width: Get.width,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          height: 100,
                          width: Get.width,
                          decoration: BoxDecoration(
                            color: whiteContainerProfile,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: Get.width / 1.4,
                                height: Get.height / 17,
                                child: controller.editBio.value
                                    ? MyTextField(
                                        submittedFun: (_) {
                                          controller.editBio.value = false;
                                        },
                                        hint: 'bio'.tr,
                                        cont: controller.bioFieldController,
                                        textInputType: TextInputType.text,
                                        width: Get.width / 2,
                                        height: 30,
                                      )
                                    : Text(
                                        textAlign: TextAlign.center,
                                        style: text_style_vsmall_black.copyWith(
                                            fontSize: 13, height: 1.5),
                                        controller
                                                .bioFieldController.text.isEmpty
                                            ? (controller.user.value.bio ??
                                                bioHint)
                                            : controller
                                                .bioFieldController.text,
                                      ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.editBio.value =
                                      !controller.editBio.value;
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Image(
                                        image: AssetImage(
                                            'assets/homecats/editBio.png')),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                        style: text_style_vsmall_black.copyWith(
                                            fontSize: 7),
                                        'edit text'.tr),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        Container(
                          height: 1,
                          width: Get.width / 1.2,
                          color: whiteDivider,
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _fieldContainer(
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                            style: text_style_vsmall_black
                                                .copyWith(fontSize: 8),
                                            'name'.tr),
                                        SizedBox(
                                          height: Get.height / 84.6,
                                        ),
                                        controller.editFirstName.value
                                            ? Expanded(
                                                child: FittedBox(
                                                  child: MyTextField(
                                                    submittedFun: (_) {
                                                      controller.editFirstName
                                                          .value = false;
                                                    },
                                                    hint: firstNameHint,
                                                    cont: controller
                                                        .firstnameFieldController,
                                                    textInputType:
                                                        TextInputType.name,
                                                    width: Get.width / 2.3,
                                                    height: 30,
                                                  ),
                                                ),
                                              )
                                            : Text(
                                                style: text_style_medium_black,
                                                controller.firstnameFieldController
                                                        .text.isEmpty
                                                    ? (controller.user.value
                                                            .firstName ??
                                                        firstNameHint)
                                                    : controller
                                                        .firstnameFieldController
                                                        .text,
                                              ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      controller.editFirstName.value =
                                          !controller.editFirstName.value;
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Image(
                                            image: AssetImage(
                                                'assets/homecats/editBio.png')),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                            style: text_style_vsmall_black
                                                .copyWith(fontSize: 7),
                                            'edit text'.tr),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Get.width / 2.2,
                            ),
                            _fieldContainer(
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                            style: text_style_vsmall_black
                                                .copyWith(fontSize: 8),
                                            'name'.tr),
                                        SizedBox(
                                          height: Get.height / 84.6,
                                        ),
                                        controller.editLastName.value
                                            ? Expanded(
                                                child: FittedBox(
                                                  child: MyTextField(
                                                    submittedFun: (_) {
                                                      controller.editLastName
                                                          .value = false;
                                                    },
                                                    hint: lastNameHint,
                                                    cont: controller
                                                        .lastnameFieldController,
                                                    textInputType:
                                                        TextInputType.name,
                                                    width: Get.width / 2.3,
                                                    height: 30,
                                                  ),
                                                ),
                                              )
                                            : Text(
                                                style: text_style_medium_black,
                                                controller
                                                        .lastnameFieldController
                                                        .text
                                                        .isEmpty
                                                    ? (controller.user.value
                                                            .lastName ??
                                                        lastNameHint)
                                                    : controller
                                                        .lastnameFieldController
                                                        .text,
                                              ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      controller.editLastName.value =
                                          !controller.editLastName.value;
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Image(
                                            image: AssetImage(
                                                'assets/homecats/editBio.png')),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                            style: text_style_vsmall_black
                                                .copyWith(fontSize: 7),
                                            'edit text'.tr),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Get.width / 2.2,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        _fieldContainer(
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: Utils.iphoneSize(
                                      50,
                                      height: false,
                                    ),
                                    child: FittedBox(
                                      child: Text(
                                          style: text_style_medium_black
                                              .copyWith(fontSize: 12),
                                          'birthdate'.tr),
                                    ),
                                  ),
                                  //  SizedBox(
                                  //   height: Utils.iphoneSize(10, height: true,),
                                  // ),
                                  Obx(
                                    () => controller.user.value.birth != null
                                        ? Text(
                                            style: text_style_vsmall_black
                                                .copyWith(fontSize: 10),
                                            controller.user.value.birth ?? '')
                                        : const SizedBox(),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Expanded(
                                child: SizedBox(
                                  height: Utils.iphoneSize(60, height: true),
                                  //width: Get.width / 1.7,
                                  child: Center(
                                      child: controller.datePicker.value),
                                ),
                              ),
                            ],
                          ),
                          Get.width,
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        _fieldContainer(
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('country'.tr),
                              SizedBox(
                                width: Get.width / 20,
                              ),
                              Expanded(child: _countryDropDown())
                            ],
                          ),
                          Get.width,
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        _fieldContainer(
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  style: text_style_vsmall_black.copyWith(
                                      fontSize: 8),
                                  'phone number'.tr),
                              const SizedBox(
                                height: 5,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                   controller.editPhone.value
                                            ? Expanded(
                                                child: FittedBox(
                                                  child: MyTextField(

                                                    submittedFun: (_) {
                                                      controller.editPhone
                                                          .value = false;
                                                    },
                                                    hint: "05**********",
                                                    textStyle: TextStyle(fontSize: 22),
                                                    cont: controller
                                                        .phoneController,
                                                    textInputType:
                                                        TextInputType.number,
                                                    width: Get.width / 0.75,
                                                    height: 3,
                                                  ),
                                                ),
                                              )
                                            : Text(
                                                style: text_style_medium_black,
                                                controller
                                                        .phoneController
                                                        .text
                                                        .isEmpty
                                                    ? (controller.user.value
                                                            .phone.toString() 
                                                        )
                                                    : controller
                                                        .phoneController
                                                        .text,
                                              ),
                                  Container(
                                    width: 70,
                                    child: GestureDetector(
                                      onTap: () {
                                       controller.editPhone.value = !controller.editPhone.value;
                                      },
                                      child:  Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Image(
                                            image: AssetImage(
                                                'assets/homecats/editBio.png')),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                            style: text_style_vsmall_black
                                                .copyWith(fontSize: 7),
                                            'edit text'.tr),
                                      ],
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Get.width,
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: Get.height / 14,
                              width: Get.width / 2,
                              child: _fieldContainer(
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        style: text_style_medium_black.copyWith(
                                            fontSize: 12),
                                        'choose gender'.tr),
                                    SizedBox(
                                      height: Get.height / 28,
                                      width: Get.width / 13,
                                      child: const Image(
                                          color: Colors.black,
                                          image: AssetImage(
                                              'assets/homecats/question-profile.png')),
                                    ),
                                  ],
                                ),
                                Get.width,
                              ),
                            ),
                            Container(
                              width: Get.width / 2.4,
                              height: Get.height / 14,
                              decoration: BoxDecoration(
                                  color: whiteContainerProfile,
                                  borderRadius: BorderRadius.circular(11),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      offset: Offset(0, 4),
                                    )
                                  ]),
                              child: Center(
                                child: GetBuilder<ProfileController>(
                                    builder: (logic) {
                                  return _selectGender();
                                }),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Get.height / 40,
                        ),
                        Container(
                          height: 1,
                          width: Get.width / 1.2,
                          color: whiteDivider,
                        ),
                        Row(
                          children: [
                            Container(
                              margin: EdgeInsets.all(Get.height / 50),
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black12,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              height: 25,
                              width: 25,
                              child: Checkbox(
                                  checkColor: Colors.transparent,
                                  side: BorderSide.none,
                                  fillColor: MaterialStateProperty.resolveWith(
                                      Utils.getCheckBoxColor),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0)),
                                  value: controller.agreedEdit,
                                  onChanged: (val) {
                                    controller.agreedEdit = val!;
                                    controller.validate();
                                  }),
                            ),
                            Expanded(
                              child: Text(
                                  textAlign: Get.locale == const Locale('ar')
                                      ? TextAlign.right
                                      : TextAlign.left,
                                  maxLines: 2,
                                  softWrap: true,
                                  overflow: TextOverflow.ellipsis,
                                  'are you done editing'.tr,
                                  style: text_style_vsmall_black.copyWith(
                                      color: Colors.black54)),
                            ),
                          ],
                        ),
                        controller.agreedEdit
                            ? Container(
                                decoration: BoxDecoration(
                                  color: purpleButton,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black26,
                                      offset: Offset(0, 5),
                                      blurRadius: 1,
                                    )
                                  ],
                                ),
                                child: MyElevatedButton(
                                  height: 60,
                                  width: Get.width / 1.1,
                                  onPressed: () {
                                    controller.userUpdate();
                                  },
                                  color: Colors.transparent,
                                  child: Text(
                                    'save changes'.tr,
                                    style: btn_text_style.copyWith(
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              )
                            : SizedBox(
                                height: Get.height / 10,
                              ),
                        SizedBox(
                          height: Get.height / 20,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // bottomNavigationBar: BottomBar(),
        ),
      );
    });
  }

  _selectGender() {
    List<DropdownMenuItem<String>> items = [
      DropdownMenuItem(
        enabled: true,
        value: 'male',
        child: Container(
          height: Get.height / 20,
          width: Get.width / 3,
          padding: EdgeInsets.symmetric(
            vertical: Utils.iphoneSize(5, height: false),
            horizontal: Utils.iphoneSize(8, height: false),
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Image(image: AssetImage('assets/images/male.png')),
              Text(
                'male'.tr,
                style: const TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
      ),
      DropdownMenuItem(
        enabled: true,
        value: 'female',
        child: Container(
          height: Get.height / 20,
          width: Get.width / 3,
          padding: EdgeInsets.symmetric(
              vertical: Utils.iphoneSize(5, height: false),
              horizontal: Utils.iphoneSize(8, height: false)),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Image(
                image: AssetImage(
                  'assets/images/female.png',
                ),
              ),
              Text(
                'female'.tr,
                style: const TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
      )
    ];
    return DropdownButton(
      underline: const SizedBox(),
      value: controller.user.value.gender,
      isExpanded: false,
      dropdownColor: Colors.transparent,
      icon: Icon(
        Icons.arrow_drop_down_outlined,
        size: Utils.iphoneSize(16, height: true),
      ),
      items: items,
      // isDense: true,
      elevation: 0,

      onChanged: (String? value) {
        controller.user.value.gender = value;
        controller.update();
      },
    );
  }

  _countryDropDown() {
    List<DropdownMenuItem<String>> items = controller.countries
        .map((element) => DropdownMenuItem(
            // onTap: () => controller.selectedCountry(element!.id!.toString()),
            value: element!.id!.toString(),
            child: Row(
              children: [
                Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                      image:
                          DecorationImage(image: NetworkImage(element.flag!))),
                ),
                const SizedBox(
                  width: 5,
                ),
                Get.locale == const Locale('ar')
                    ? Text(element.nameAr!)
                    : Text(element.nameEn!)
              ],
            )))
        .toList();
    return DropDownList(
      items: items,
      hint: 'country'.tr,
      value: controller.user.value.countryId == null
          ? null
          : controller.user.value.countryId?.toString(),
      onChanged: (value) {
        controller.selectCountry(value);
      },
    );
  }

  _fieldContainer(child, width) {
    return Container(
        padding: EdgeInsets.symmetric(
            vertical: Utils.iphoneSize(10, height: true),
            horizontal: Utils.iphoneSize(10, height: true)),
        width: width,
        height: 82,
        decoration: BoxDecoration(
            color: whiteContainerProfile,
            borderRadius: BorderRadius.circular(11),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 4),
              )
            ]),
        child: child);
  }

  _editProfileBar() {
    return Container(
      height: Get.height / 2.3,
      width: Get.width,
      color: Colors.white38,
      child: Stack(
        // alignment: Alignment.center,
        children: [
          Column(
            children: [
              Container(
                height: Get.height / 3.5,
                width: Get.width,
                padding: const EdgeInsets.only(bottom: 6),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(35),
                        bottomLeft: Radius.circular(35)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 3,
                        spreadRadius: 2,
                        offset: Offset(0, 2),
                      ),
                    ]),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(35),
                        bottomLeft: Radius.circular(35)),
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      opacity: 0.6,
                      image: controller.editedBackgroundImage.value
                          ? FileImage(
                              File(controller.bgImage.value!),
                            )
                          : MyImage(
                              path: controller.user.value.coverImage,
                              defaultPath: 'assets/images/home_card_back.png',
                            ).myImageProvider(),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            width: Get.width / 10,
                          ),
                          Text(
                              style: text_style_vsmale_wieght,
                              'edit profile'.tr),
                          // SizedBox(width: Get.width/,),
                          InkWell(
                            onTap: () {
                              _pickBgImage();
                            },
                            child: SizedBox(
                              height: Get.height / 18.1,
                              width: Get.width / 8.3,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Image(
                                    image: const AssetImage(
                                        'assets/homecats/camera1.png'),
                                    height: Get.height / 25.1,
                                    width: Get.width / 15.3,
                                  ),
                                  Text(style: text_style_vvsmall, 'change'.tr),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: Utils.iphoneSize(
                          12,
                          height: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: -13,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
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
                                color: controller.editedProfileImage.value
                                    ? Colors.green
                                    : Colors.red,
                                borderRadius: BorderRadius.circular(100),
                                image: const DecorationImage(
                                  image: AssetImage(
                                      'assets/homecats/camera-profile.png'),
                                )),
                          ),
                          const SizedBox(
                            height: 3,
                          ),
                          Text(
                              style:
                                  text_style_vsmall_black.copyWith(fontSize: 7),
                              'change profile picture'.tr),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: Get.width / 20,
                    ),
                    ProfileImageWithGifFrame(
                      user: controller.user.value,
                      ifEdited: controller.editedProfileImage.value,
                    ),
                    SizedBox(
                      width: Get.width / 4.6,
                    ),
                  ],
                ),
                SizedBox(
                  height: Get.height / 84.6,
                ),
                Text(
                    style: text_style_vsmall_black.copyWith(fontSize: 26),
                    '${controller.user.value.firstName} ${controller.user.value.lastName}'),
                SizedBox(
                  height: Get.height / 84.6,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                        style: text_style_vsmall_black,
                        'iD :${controller.user.value.uID}'),
                    const SizedBox(
                      width: 5,
                    ),
                    Container(
                      child: Utils.copyId(
                          child: const Image(
                              color: Colors.black,
                              image: AssetImage('assets/homecats/copy2.png')),
                          text: controller.user.value.uID.toString()),
                    ),
                  ],
                ),
                SizedBox(
                  height: Get.height / 40,
                ),
              ],
            ),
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
    log(pickedFile?.path ?? "not found");
    if (pickedFile != null) {
      controller.editedProfileImage.value = true;
      controller.image.value = pickedFile.path;
      log(controller.image.value);
    }
  }

  _pickBgImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      controller.editedBackgroundImage.value = true;
      controller.bgImage.value = pickedFile.path;
    }
  }
}
