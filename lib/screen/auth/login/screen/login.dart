import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/auth/login/controller/login_controller.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:alma_chat/widgets/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/drop_down.dart';

class Login extends GetView<LoginController> {
  const Login({Key? key}) : super(key: key);

  // TextEditingController phone_controller = TextEditingController();
  // TextEditingController country_key = TextEditingController(text: '+966');
  // TextEditingController pass_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: Directionality(
          textDirection: TextDirection.ltr,
          child: controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: pink,
                  ),
                )
              : SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                    ),
                    width: MediaQuery.of(context).size.width,
                    //height: MediaQuery.of(context).size.height,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          'assets/images/login_bg.jpg',
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 10,
                        ),
                        Image.asset(
                          "assets/images/logo.png",
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 10,
                        ),
                        Image.asset(
                          "assets/images/welcome.png",
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 17,
                        ),
                        SizedBox(
                          // color: Colors.red,
                          height: Utils.iphoneSize(
                            70,
                            height: true,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10),),
                                //color: Colors.red,
                                //height: 60,
                                width: 90,
                                child: Center(
                                  child: GetBuilder(
                                    builder: ((LoginController controller) => _countryDropDown()),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Center(
                                child: MyTextField(
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.phone,
                                  icon: Image.asset(
                                    'assets/images/User_box_light.png',
                                  ),
                                  cont: controller.phoneController,
                                  height: 60,
                                  width: MediaQuery.of(context).size.width - 160,
                                  hint: 'phone number'.tr,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          isPassword: true,
                          textInputAction: TextInputAction.done,
                          textInputType: TextInputType.visiblePassword,
                          icon: Image.asset(
                            'assets/images/Chield_check_light.png',
                          ),
                          cont: controller.passwordController,
                          height: 60,
                          width: MediaQuery.of(context).size.width,
                          hint: 'password'.tr,
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 20,
                        ),
                        MyElevatedButton(
                          height: MediaQuery.of(context).size.height * 0.067,
                          width: MediaQuery.of(context).size.width * 0.56,
                          onPressed: () {
                            controller.signIn();
                          },
                          borderRadius: BorderRadius.circular(
                            11,
                          ),
                          child: Text(
                            'login'.tr,
                            style: btn_text_style,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          "forgot password".tr,
                          style: text_style_small,
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 10,
                        ),
                        Image.asset(
                          "assets/images/infinity_login.png",
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              "privacy policy".tr,
                              style: text_style_small,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 0,
                              ),
                              child: Text(
                                "|",
                                style: text_style_big,
                              ),
                            ),
                            Text(
                              "user consent".tr,
                              style: text_style_small,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 15,
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  _countryDropDown() {
    List<DropdownMenuItem<String>> items = controller.countries
        .map(
          (element) => DropdownMenuItem(
            value: element!.id!.toString(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(element.flag!),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 2,
                ),
                Text(
                  element.phoneCode.toString(),
                  textScaleFactor: 0.8,
                ),
              ],
            ),
          ),
        )
        .toList();
    return Center(
      child: items.isNotEmpty
          ? DropdownButton(
        underline: SizedBox(),
              items: items,
              onChanged: ((value) {
                controller.selectCountry(value);
              }),
              menuMaxHeight: 225,
              hint:Text( 'country'.tr),
              value: controller.countryId.toString(),
            )
          : const SizedBox(),
    );
  }
}
