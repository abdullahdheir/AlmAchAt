import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:alma_chat/screen/user_profile/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../widgets/my_elevated_btn.dart';

class FirstProfilePage extends GetView<ProfileController> {
  const FirstProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.getAgencyDetails();
    return Obx(
      () => Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _divider('main pages'.tr),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _mainPageButtons(
                    'bag'.tr,
                    'assets/homecats/bagProfile.png',
                    purpleButtonProfile,
                    mainBagButtonProfileBG,
                    mainBagButtonProfile,
                    targetScreen: AppRoute.BAG,
                  ),
                  _mainPageButtons(
                      'store'.tr,
                      'assets/homecats/storeProfile.png',
                      blueButtonProfile,
                      mainStoreButtonProfileBG,
                      mainStoreButtonProfile,
                      targetScreen: AppRoute.PRODUCTS),
                  _mainPageButtons(
                      'wallet'.tr,
                      'assets/homecats/walletProfile.png',
                      greenButtonProfile,
                      mainWalletButtonProfileBG,
                      mainWalletButtonProfile,
                      targetScreen: AppRoute.WALLET),
                  _mainPageButtons(
                      'VIP'.tr,
                      'assets/homecats/vipProfile.png',
                      redButtonProfile,
                      mainVipButtonProfileBG,
                      mainVipButtonProfile,
                      targetScreen: AppRoute.VipScreen),
                ],
              ),
            ),
          ),
          _divider('duties and progress'.tr),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                controller.user.value.hasAgency == false
                    ? const SizedBox()
                    : _guestManagement(),
                const SizedBox(
                  height: 10,
                ),

                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: controller.user.value.isChargeAgent == 0
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceAround,
                  children: [
                    controller.user.value.isChargeAgent == 0
                    ? const SizedBox()
                        :_buttons(
                      'charge system'.tr,
                      "assets/images/charge1.gif",
                      Get.height / 15,
                      Get.width / 2.5,
                          [Color(0xFFFFC700), Color(0xffF1972D)],
                      chargeSystemButton, () {
                      // Get.toNamed(AppRoute.CHARGE_SYSTEM);
                      launchUrl(Uri.parse("https://back.alma-chat.com/charge-agent"));
                      }),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal:
                            controller.user.value.isChargeAgent == 0 ? 12 : 0,
                      ),
                      child:
                      _buttons(
                          'levels'.tr,
                          "assets/images/level.gif",
                          Get.height / 15,
                          Get.width / (controller.user.value.isChargeAgent== 0 ? 1.12 : 2.5),
                            [Color(0xFF3F93E0), Color(0xff4BCDDF)],
                          levelSystemButton, () {
                        Get.toNamed(AppRoute.MainLevel);
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _divider('participating and presence'.tr),
          _buttons(
              'joining agencies'.tr,
              "assets/images/Group 89854.gif",
              Get.height / 15,
              Get.width / 1.12,
    [Color(0xFFFF9A9E), Color(0xffFECFEF)],
              shareAndExistButtonProfile, () {
            Get.toNamed(AppRoute.Agency);
          }),
          _divider('diamonds system'.tr),
          _buttons('room'.tr, 'assets/mic-trophy/mic.gif', Get.height / 15,
              Get.width / 1.12,
    [Color(0xFF97EB6F), Color(0xff8D0EFC1)],systemAlmaTwoButtonProfile, () {
            Get.toNamed(AppRoute.CREATE_ROOM);
          }),
          SizedBox(
            height: Get.height / 84,
          ),
          _buttons('settings'.tr, "assets/images/privacy22.gif", Get.height / 15,
              Get.width / 1.12,
              [Color(0xFFE0C3FC), Color(0xff8EC5FC)],systemAlmaOneButtonProfile, () {
            Get.toNamed(AppRoute.SETTINGS);
          }),
          SizedBox(
            height: Get.height / 84,
          ),
          _buttons(
              'privacy policy'.tr,
              "assets/images/privacynew2.gif",
              Get.height / 15,
              Get.width / 1.12,
              [Color(0xFFFCCB90), Color(0xffD57EEB)],
              systemAlmaTwoButtonProfile, () {
            Get.toNamed(AppRoute.PRIVACY);
          }, true),
          SizedBox(
            height: Get.height / 84,
          ),


          _buttons(
              'terms and conditions'.tr,
              "assets/images/abu.gif",
              Get.height / 15,
              Get.width / 1.12,
    [Color(0xFFFF8D9B), Color(0xffFFE3E7)],
              systemAlmaTwoButtonProfile, () {
            Get.toNamed(AppRoute.SERVICE);
          }),
          SizedBox(
            height: Get.height / 84,
          ),
        ],
      ),
    );
  }

  _mainPageButtons(text, image, textColor, gradientBG, gradient,
      {String? targetScreen}) {
    return GestureDetector(
      onTap: () {
        if (targetScreen != null) {
          Get.toNamed(targetScreen);
        }
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: Get.height / 6,
            width: Get.width / 4.5,
            decoration: BoxDecoration(
              gradient: gradientBG,
              borderRadius: BorderRadius.circular(27),
            ),
          ),
          Positioned(
            bottom: 1,
            child: Container(
              height: Get.height / 9,
              width: Get.width / 4.5,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(27),
                // image: const DecorationImage(
                //   // image: AssetImage('assets/homecats/temp.png'),
                //
                //   image: AssetImage(
                //       'assets/homecats/butoonBG.gif'),
                // )
              ),
            ),
          ),
          Column(
            // mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                height: 60,
                width: 60,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  // color: Colors.pink,
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(width: 5, color: Colors.white70),
                ),
                child: Image(
                  fit: BoxFit.fill,
                  image: AssetImage(image),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                  style: text_style_profile_name.copyWith(
                      fontSize: 12, color: textColor),
                  '$text'),
            ],
          ),
        ],
      ),
    );
  }

  _guestManagement() {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoute.MainHost);
      },
      child:   //إدارة المضيفين
      Container(
        width: double.infinity,
        height: 95,
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/images/Rectangle.gif'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(14.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20,top: 15),
              child: Text(
                'host management'.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  ' قائمة\nالمضيفين',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.0,

                  ),
                ),
                SizedBox(width: 5,),
                Container(
                  width: 35,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: Obx(() => Text(controller.hostsCount.value.toString(),style: TextStyle(color: Colors.red,fontSize: 11,fontWeight: FontWeight.bold),)),alignment: AlignmentDirectional.center,
                ),
                SizedBox(width: 10,),
                Text(
                  'معدل\nالنشاط',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.0,

                  ),
                ),
                SizedBox(width: 5,),
                Container(
                  width: 35,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: Text("100%",style: TextStyle(color: Colors.green,fontSize: 11,fontWeight: FontWeight.bold),),alignment: AlignmentDirectional.center,
                ),
                SizedBox(width: 10,),

              ],
            )
          ],
        ),
      ),
    );
  }

  _buttons(
      String text,
      String image,
      double height,
      double width,
      List<Color> colors,
      LinearGradient linearGradient,
      void Function()? onPressed,
      [bool needScale = false]
      ) {
    return
      Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(11),
        ),
        child:MyElevatedButton(
          onPressed: onPressed,
          gradient: linearGradient,
          height: height,
          width: width,
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          child: Row(
            children: [
              Image.asset("$image",width: 35,height: 35,),
              SizedBox(
                width: Get.width / 41.4,
              ),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '$text',
                    style: text_style_vsmale_wieght,
                  ),
                ),
              ),
            ],
          ),
        )
      );
  }

  _buttonsPrivacy(
      String text,
      String image,
      double height,
      double width,
      List<Color> colors,
      LinearGradient linearGradient,
      void Function()? onPressed,
      [bool needScale = false]
      ) {
    return
      Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(11),
          ),
          child:MyElevatedButton(
            onPressed: onPressed,
            gradient: linearGradient,
            height: height,
            width: width,
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            child: Row(
              children: [
                Image.asset("$image",width: 60,height: 60,),
                SizedBox(
                  width: Get.width / 41.4,
                ),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30),
                      child: Text(
                        '$text',
                        style: text_style_vsmale_wieght,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
      );
  }
  _divider(text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: Get.width / 20,
          ),
          Text(style: text_style_profile_sperator, '$text'),
          SizedBox(
            width: Get.width / 41,
          ),
          Expanded(
              child: Container(
            height: 1,
            color: greyDivider,
          )),
          SizedBox(
            width: Get.width / 27.6,
          ),
        ],
      ),
    );
  }
}
