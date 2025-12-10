
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Service/Config/theme.dart';
import '../../../../Service/Config/widgets.dart';
import '../../../../Service/Router/routes.dart';
import '../../../../Service/util.dart';
import '../../../../widgets/my_elevated_btn.dart';
import '../../../../widgets/my_text_field.dart';
import '../controller/login_controller.dart';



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
                  child: Stack(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        //height: MediaQuery.of(context).size.height,
                        decoration: const BoxDecoration(
                            color: Color(0xFF310062)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                           Stack(
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 397,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage('assets/images/imageregister.gif'),
                                      fit: BoxFit.cover,
                                    ),

                                  ),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 743,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment(0.00, -1.00),
                                      end: Alignment(0, 1),
                                      colors: [Color(0x7C310062),Color(0xFF310062),  Color(0xFF310062)],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 280,
                                  child: Image.asset(
                                    "assets/images/img_4.png",width: 250,height: 250,
                                  ),
                                ),
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 215,
                                  child: SizedBox(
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
                                          decoration: ShapeDecoration(
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(width: 1, color: Colors.white),
                                              borderRadius: BorderRadius.circular(19),
                                            ),
                                          ),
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
                                            borderredu: 19,
                                            textStyle: TextStyle(
                                                color: Colors.white
                                            ),
                                            side: Colors.white,
                                            color: Colors.transparent,
                                            textInputAction: TextInputAction.next,
                                            textInputType: TextInputType.phone,
                                            icon: Image.asset(
                                              'assets/images/img_3.png',width: 5,height: 5,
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
                                ),
                                Positioned(
                                  left: 20,
                                  right: 20,
                                  bottom: 135,
                                  child: MyTextField(
                                    textStyle: TextStyle(
                                        color: Colors.white
                                    ),
                                    borderredu: 19,
                                    side: Colors.white,
                                    color: Colors.transparent,
                                    isPassword: true,
                                    textInputAction: TextInputAction.done,
                                    textInputType: TextInputType.visiblePassword,
                                    icon: Image.asset(
                                      'assets/images/img_5.png',width: 5,height: 5,
                                    ),
                                    cont: controller.passwordController,
                                    height: 60,
                                    width: MediaQuery.of(context).size.width,
                                    hint: 'password'.tr,
                                  ),
                                ),
                                Positioned(
                                  left: 50,
                                  right: 50,
                                  bottom: 50,
                                  child: MyElevatedButton(
                                    color:   Color(0xFFC8289C),
                                    height: MediaQuery.of(context).size.height * 0.067,
                                    width: MediaQuery.of(context).size.width * 0.56,
                                    onPressed: () async{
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
                                ),
                              ],
                            ),
                            Text(
                              "forgot password".tr,
                              style: text_style_small,
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height / 20,
                            ),

                             Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            Get.toNamed(AppRoute.PRIVACY);
                          },
                          child: Text(
                            "privacy policy".tr,
                            style: text_style_small,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            "|",
                            style: text_style_big,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                              Get.toNamed(AppRoute.SERVICE);
                          },
                          child: Text(
                            "user consent".tr,
                            style: text_style_small,
                          ),
                        ),
                      ],
                ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height / 15,
                            ),
                          ],
                        ),
                      ),
                    ],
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
        dropdownColor: Color(0xFF7E46B6),
      style: TextStyle(color: Colors.white),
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
