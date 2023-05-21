import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:alma_chat/screen/user_profile/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../widgets/my_elevated_btn.dart';

class FirstProfilePage extends GetView<ProfileController> {
  const FirstProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                Row(
                  mainAxisAlignment: controller.user.value.isChargeAgent == 0
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceAround,
                  children: [
                    controller.user.value.isChargeAgent == 0
                        ? const SizedBox()
                        : _buttons(
                            'charge system'.tr,
                            FontAwesomeIcons.dollarSign,
                            Get.height / 14,
                            Get.width / 2.2,
                            chargeSystemButton, () {
                            Get.toNamed(AppRoute.CHARGE_SYSTEM);
                          }),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal:
                            controller.user.value.isChargeAgent == 0 ? 12 : 0,
                      ),
                      child: _buttons(
                          'levels'.tr,
                          FontAwesomeIcons.house,
                          Get.height / 14,
                          Get.width / 2.2,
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
              FontAwesomeIcons.medal,
              Get.height / 15,
              Get.width / 1.12,
              shareAndExistButtonProfile, () {
            Get.toNamed(AppRoute.Agency);
          }),
          _divider('diamonds system'.tr),
          _buttons('room'.tr, FontAwesomeIcons.peopleRoof, Get.height / 15,
              Get.width / 1.12, systemAlmaTwoButtonProfile, () {
            Get.toNamed(AppRoute.CREATE_ROOM);
          }),
          SizedBox(
            height: Get.height / 84,
          ),
          _buttons('settings'.tr, FontAwesomeIcons.gear, Get.height / 15,
              Get.width / 1.12, systemAlmaOneButtonProfile, () {
            Get.toNamed(AppRoute.SETTINGS);
          }),
          SizedBox(
            height: Get.height / 84,
          ),
          _buttons(
              'privacy policy'.tr,
              FontAwesomeIcons.shield,
              Get.height / 15,
              Get.width / 1.12,
              systemAlmaTwoButtonProfile, () {
            Get.toNamed(AppRoute.PRIVACY);
          }, true),
          SizedBox(
            height: Get.height / 84,
          ),
          _buttons(
              'terms and conditions'.tr,
              FontAwesomeIcons.shield,
              Get.height / 15,
              Get.width / 1.12,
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
      child: Stack(
        children: [
          Container(
            height: Get.height / 8,
            width: Get.width / 1.1,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
            ),
            child:
                Image.asset(fit: BoxFit.fill, 'assets/homecats/guestMang.png'),
          ),
          Positioned(
            left: 8,
            top: 15,
            child: Column(
              children: [
                Text(
                    style: text_style_vvsmall.copyWith(fontSize: 25),
                    'host management'.tr),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buttons(text, IconData icon, double height, double width,
      LinearGradient linearGradient, void Function()? onPressed,
      [bool needScale = false]) {
    return MyElevatedButton(
      onPressed: onPressed,
      gradient: linearGradient,
      height: height,
      width: width,
      borderRadius: BorderRadius.circular(11),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.white),
          SizedBox(
            width: Get.width / 41.4,
          ),
          Flexible(
              child: FittedBox(
                  child: Text(style: text_style_vsmale_wieght, '$text'))),
        ],
      ),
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
