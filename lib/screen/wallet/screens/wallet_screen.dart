import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/wallet/controllers/wallet_controller.dart';
import 'package:alma_chat/screen/wallet/style.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../store/widgets/app_bar.dart';

class WalletScreen extends GetView<WalletController> {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(
          250,
        ),
        child: AppBarWidget(),
      ),
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height / 3.5,
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              image: DecorationImage(
                  alignment: Alignment.bottomCenter, fit: BoxFit.cover, image: AssetImage('assets/wallet/wallet-screen.gif')),
            ),
          ),
          Expanded(
            child: Container(
              // height: MediaQuery.of(context).size.height / 1.77,
              // width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Obx(() => InkWell(
                          onTap: () => Get.toNamed(AppRoute.BUY_COINS), child: _coins(coins: controller.appController.user?.coins ?? 0))),
                    ),
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Obx(() => _diamonds(diamonds: controller.appController.user?.diamonds ?? 0))),
                    Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: _diamondsExchange()),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _diamondsExchange() {
    return Container(
      height: Utils.iphoneSize(205, height: false),
      width: MediaQuery.of(Get.context!).size.width,
      padding: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(241, 232, 255, 1),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Container(
            height: Utils.iphoneSize(40, height: true),
            width: MediaQuery.of(Get.context!).size.width,
            decoration: BoxDecoration(
              gradient: diamondsExchangeGard,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Center(
              child: Text(style: diamondsExchangeText, 'exchange diamonds'.tr),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                const Expanded(
                    flex: 2,
                    child: Image(
                      image: AssetImage('assets/wallet/diamonds-exchange.gif'),
                    )),
                Expanded(
                  flex: 4,
                  child: Container(
                    margin: const EdgeInsets.only(left: 15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _numberOfDiamondsExchange(),
                        SizedBox(
                          height: Utils.iphoneSize(40, height: false),
                          width: Utils.iphoneSize(230, height: false),
                          child: MyElevatedButton(
                            borderRadius: BorderRadius.circular(9),
                            gradient: diamondsExchangeButtonGard,
                            onPressed: () {
                              controller.chkDiamondsCount();
                              // Get.dialog(exchangeConfirm());
                            },
                            child: FittedBox(
                              child: Text(maxLines: 1, style: diamondsExchangeButtonText, 'exchange diamonds'.tr),
                            ),
                          ),
                        ),
                        _numberOfCoinsExchange(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _numberOfDiamondsExchange() {
    return Container(
      height: Utils.iphoneSize(40, height: false),
      width: Utils.iphoneSize(230, height: false),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: purpleLightContainer,
      ),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            width: 10,
          ),
          Center(
            child: Text(
              style: diamondsNumberText,
              'diamonds count'.tr,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(9),
              ),
              child: TextField(
                  keyboardType: TextInputType.number,
                  // textAlign: TextAlign.right,
                  controller: controller.diamondsAmountTextController,
                  style: diamondsText,
                  onChanged: (val) {
                    controller.diamondsToCharge.value = ((int.tryParse(val) ?? 0) / 2).round();
                  },
                  decoration: InputDecoration(
                    filled: true,
                    contentPadding: const EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
                    alignLabelWithHint: true,
                    fillColor: Colors.white,
                    hintText: '100',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                    ),
                    // labelText: text,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      // borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  )),
            ),
          )
        ],
      ),
    );
  }

  Widget _numberOfCoinsExchange() {
    return Container(
      height: Utils.iphoneSize(40, height: false),
      width: Utils.iphoneSize(230, height: false),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: purpleLightContainer,
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 10,
          ),
          Center(
            child: Text(
              style: diamondsNumberText,
              'coins count'.tr,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Container(
              height: Utils.iphoneSize(40, height: false),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Center(
                child: Obx(
                  () => Text(
                    style: diamondsText,
                    Utils.moneyFormatter(controller.diamondsToCharge.value),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _coins({required coins}) {
    String temp = Utils.moneyFormatter(coins);
    return Container(
        height: Utils.iphoneSize(182, height: false),
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          boxShadow: [
            BoxShadow(
              color: greyShadow,
              offset: const Offset(1, 4),
            )
          ],
        ),
        child: Column(
          children: [
            Container(
              height: Utils.iphoneSize(134, height: false),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
                image: DecorationImage(fit: BoxFit.fill, image: AssetImage('assets/wallet/banner-coins.gif')),
              ),
            ),
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(13)),
                        color: orangeLightContainer,
                      ),
                      child: Center(
                        child: Text(style: coinsText, 'you owned'.tr),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(13)),
                        color: orangeContainer,
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FittedBox(child: Text(style: coinsText, temp)),
                            const Padding(
                              padding: EdgeInsets.all(4),
                              child: Image(image: AssetImage('assets/wallet/coins-in-banner.gif')),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  Widget _diamonds({required diamonds}) {
    String temp = Utils.moneyFormatter(diamonds);
    return Container(
      height: Utils.iphoneSize(176, height: false),
      padding: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: greyShadow,
            offset: const Offset(1, 4),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          image: const DecorationImage(fit: BoxFit.fill, image: AssetImage('assets/wallet/banner-diamonds.gif')),
        ),
        child: Align(
          alignment: const Alignment(-0.7, 0.6),
          child: SizedBox(
            width: Utils.iphoneSize(206, height: false),
            height: Utils.iphoneSize(30, height: true),
            // decoration: BoxDecoration(
            //     color: Colors.red, borderRadius: BorderRadius.circular(13)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                    width: Utils.iphoneSize(150, height: false),
                    child: FittedBox(
                      child: Text(maxLines: 1, style: diamondsText, temp),
                    )),
                const Image(image: AssetImage('assets/wallet/daiamonds-in-banner.gif')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
