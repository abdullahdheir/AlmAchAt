import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/auth/register/controller/register_controller.dart';
import 'package:alma_chat/widgets/drop_down.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:alma_chat/widgets/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Register extends GetView<RegisterController> {
  const Register({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: Get.width,
        height: Get.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_bg.jpg'),
            fit: BoxFit.fill,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Directionality(
            textDirection: Get.locale == const Locale('ar')
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: controller.isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 6,
                          ),
                          Image.asset("assets/images/user_box.png"),
                          const SizedBox(
                            height: 20,
                          ),
                          FittedBox(
                            child: Text(
                              "register new host".tr,
                              style: text_style_page_title,
                            ),
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 1,
                                child: MyTextField(
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.name,
                                  cont: controller.firstNameController,
                                  height: 60,
                                  hint: 'first name'.tr,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                flex: 1,
                                child: MyTextField(
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.name,
                                  cont: controller.lastNameController,
                                  height: 60,
                                  hint: 'last name'.tr,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          GetBuilder(
                              builder: ((RegisterController controller) =>
                                  _countryDropDown())),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 3,
                                child: MyTextField(
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.phone,
                                  cont: controller.phoneController,
                                  height: 60,
                                  hint: 'phone number'.tr,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                flex: 1,
                                child: MyTextField(
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.phone,
                                  height: 60,
                                  readOnly: true,
                                  hint: controller.selectedCountry!.phoneCode !=
                                          null
                                      ? controller.selectedCountry!.phoneCode
                                          .toString()
                                      : '0',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          MyTextField(
                            isPassword: true,
                            textInputAction: TextInputAction.next,
                            textInputType: TextInputType.visiblePassword,
                            cont: controller.passwordController,
                            height: 60,
                            hint: 'password'.tr,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          MyTextField(
                            isPassword: true,
                            textInputAction: TextInputAction.next,
                            textInputType: TextInputType.visiblePassword,
                            cont: controller.confirmController,
                            height: 60,
                            hint: 'confirm password'.tr,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          GetBuilder<RegisterController>(
                            init: RegisterController(),
                            id: controller.gender,
                            builder: ((RegisterController controller) => Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          side: BorderSide(
                                            width: 2,
                                            color: controller.gender == "female"
                                                ? Colors.red
                                                : Colors.white,
                                            style: BorderStyle.solid,
                                          ),
                                          backgroundColor: Colors.white,
                                          minimumSize: const Size(
                                            174,
                                            45,
                                          ),
                                          shadowColor: Colors.transparent,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(
                                                10,
                                              ),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          controller.gender = 'female';
                                          controller.update(['gender']);
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "female".tr,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 18,
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Image.asset(
                                              "assets/images/female.png",
                                              width: 20,
                                              height: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          side: BorderSide(
                                            width: 2,
                                            color: controller.gender == "male"
                                                ? Colors.blue
                                                : Colors.white,
                                            style: BorderStyle.solid,
                                          ),
                                          backgroundColor: Colors.white,
                                          minimumSize: const Size(
                                            174,
                                            45,
                                          ),
                                          shadowColor: Colors.transparent,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(
                                                10,
                                              ),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          controller.gender = 'male';
                                          controller.update(['gender']);
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "male".tr,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 18,
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Image.asset(
                                              "assets/images/male.png",
                                              width: 20,
                                              height: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          GetBuilder<RegisterController>(
                            init: RegisterController(),
                            id: controller.agreed,
                            builder: ((RegisterController controller) {
                              return Column(
                                children: [
                                  InkWell(
                                    onTap: () {},
                                    child: Row(
                                      children: [
                                        Theme(
                                          data: ThemeData(
                                              primaryColor: Colors.white,
                                              unselectedWidgetColor:
                                                  Colors.white),
                                          child: Checkbox(
                                              value: controller.agreed,
                                              onChanged: (val) {
                                                controller.agreed = val!;
                                              }),
                                        ),
                                        Expanded(
                                          child: Text(
                                              textDirection: Get.locale ==
                                                      const Locale('ar')
                                                  ? TextDirection.rtl
                                                  : TextDirection.ltr,
                                              //textAlign: TextAlign.right,
                                              maxLines: 2,
                                              softWrap: true,
                                              overflow: TextOverflow.ellipsis,
                                              "register validation".tr,
                                              style: text_style_vsmall),
                                        ),
                                      ],
                                    ),
                                  ),
                                  controller.agreed
                                      ? MyElevatedButton(
                                          height: 51,
                                          width: 240,
                                          onPressed: () {
                                            controller.signUp();
                                          },
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          child: Text(
                                            'continue'.tr,
                                            style: btn_text_style,
                                          ),
                                        )
                                      : Container(),
                                ],
                              );
                            }),
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 6,
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
      // ),
    );
  }

  _countryDropDown() {
    List<DropdownMenuItem<String>> items = controller.countries
        .map((element) => DropdownMenuItem(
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
      onChanged: ((value) {
        controller.selectCountry(value);
      }),
      hint: 'country'.tr,
      value: controller.countryId.toString(),
    );
  }
}
