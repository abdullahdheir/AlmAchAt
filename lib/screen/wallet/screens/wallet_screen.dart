import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/app_controller.dart';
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
    controller.getHostingDetails();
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
                  alignment: Alignment.bottomCenter,
                  fit: BoxFit.cover,
                  image: AssetImage('assets/wallet/wallet-screen.gif')),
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
                          onTap: () => Get.toNamed(AppRoute.BUY_COINS),
                          child: _coins(
                              coins:
                                  controller.appController.user?.coins ?? 0))),
                    ),
                    Obx(() => AnimatedContainer(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                          transformAlignment: Alignment.topCenter,
                          height: controller.showDetails.value ? 270 : 155,
                          decoration: BoxDecoration(
                              color: Color(0xffD9BBFF),
                              borderRadius: BorderRadius.circular(9)),
                          child: Column(
                            children: [
                              Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  child: Obx(() => _diamonds(
                                      diamonds: controller
                                              .appController.user?.diamonds ??
                                          0))),
                              Obx(() => controller.showDetails.value
                                  ? _agencyDetails()
                                  : SizedBox())
                            ],
                          ),
                        )),
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child:
                            //_Viewlog()
                            _diamondsExchange()),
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
    return Padding(
      padding: const EdgeInsets.only(right: 9, left: 9),
      child: Container(
        height: Utils.iphoneSize(140, height: false),
        width: MediaQuery.of(Get.context!).size.width,
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _numberOfDiamondsExchange(),
                _numberOfCoinsExchange(),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: Utils.iphoneSize(40, height: false),
                width: MediaQuery.of(Get.context!).size.width,
                child: MyElevatedButton(
                  borderRadius: BorderRadius.circular(9),
                  color: Color.fromRGBO(255, 138, 0, 1),
                  onPressed: () {
                    controller.chkDiamondsCount();
                    // Get.dialog(exchangeConfirm());
                  },
                  child: FittedBox(
                    child: Text(
                        maxLines: 1,
                        style: TextStyle(color: Colors.white),
                        'exchange diamonds'.tr),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _numberOfDiamondsExchange() {
    return Container(
      height: Utils.iphoneSize(55, height: false),
      width: Utils.iphoneSize(180, height: false),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: Colors.purple,
      ),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            width: 10,
          ),
          Center(
            child: Text(
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold),
              'diamonds count'.tr,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                height: Utils.iphoneSize(40, height: false),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: TextField(
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    // textAlign: TextAlign.right,
                    controller: controller.diamondsAmountTextController,
                    style: diamondsText,
                    onChanged: (val) {
                      controller.diamondsToCharge.value =
                          ((int.tryParse(val) ?? 0) / 2).round();
                    },
                    decoration: InputDecoration(
                      filled: true,
                      contentPadding:
                          const EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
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
                        borderSide: BorderSide.none,
                      ),
                    )),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _numberOfCoinsExchange() {
    return Container(
      height: Utils.iphoneSize(55, height: false),
      width: Utils.iphoneSize(180, height: false),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: Colors.orange,
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 10,
          ),
          Center(
            child: Text(
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold),
              'coins count'.tr,
            ),
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                height: Utils.iphoneSize(40, height: false),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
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
          ),
        ],
      ),
    );
  }

  /*Widget _coins({required coins}) {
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
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(13),
                            topRight: Radius.circular(13),
                            bottomLeft: Radius.circular(13),
                            bottomRight: Radius.circular(162),
                          ),
                  color: orangeContainer,
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FittedBox(child: Text(style: coinsText, temp)),

                           /* const Padding(
                              padding: EdgeInsets.all(4),
                              child: Image(image: AssetImage('assets/wallet/coins-in-banner.gif')),
                            ),*/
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
  }*/

  Widget _coins({required coins}) {
    String temp = Utils.moneyFormatter(coins);

    return Container(
      width: Utils.iphoneSize(395, height: false),
      height: Utils.iphoneSize(260, height: true),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: 395,
              height: 223,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage('assets/wallet/coins_fill.gif')),
              ),
            ),
          ),
          Positioned(
            left: 31,
            top: 117,
            child: Container(
              width: 130,
              height: 38,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 130,
                      height: 38,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 3,
                    child: SizedBox(
                      width: 135,
                      height: 25,
                      child: Center(
                        child: Text(
                          'شحن رصيد', //تعديل اللغة
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFB66701),
                            fontSize: 15,
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 180,
            child: Container(
              width: 394,
              height: 53,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 394,
                      height: 53,
                      decoration: ShapeDecoration(
                        color: Color(0xFFFCAA35),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 239,
                      height: 53,
                      decoration: ShapeDecoration(
                        color: Color(0xFFFED635),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(13),
                            topRight: Radius.circular(162),
                            bottomLeft: Radius.circular(13),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 65,
                    top: 6,
                    child: SizedBox(
                      width: 135,
                      height: 43,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FittedBox(child: Text(style: coinsText, temp)),
                          const Padding(
                            padding: EdgeInsets.all(4),
                            child: Image(
                                image: AssetImage(
                                    'assets/wallet/coins-in-banner.gif')),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 235,
                    top: 9,
                    child: SizedBox(
                      width: 120.55,
                      height: 37.48,
                      child: Text(
                        'you owned'.tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*Widget _diamonds({required diamonds}) {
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
  }*/

  Widget _diamonds({required diamonds}) {
    String temp = Utils.moneyFormatter(diamonds);

    return Container(
      width: 395,
      height: 133,
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment(-1.00, 0.00),
          end: Alignment(1, 0),
          colors: [Color(0xFF8E02B1), Color(0xFF4A00D6)],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 4,
            offset: Offset(0, 4),
            spreadRadius: 0,
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text(
                    'Diamond',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'الألماس',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Container(
                width: 205,
                height: 85,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 5,
                      child: Container(
                        width: 170,
                        height: 42,
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(13),
                              topRight: Radius.circular(13),
                              bottomLeft: Radius.circular(13),
                              bottomRight: Radius.circular(34.50),
                            ),
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'تارغت المضيف', //
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Color(0xFFF41472),
                                fontSize: 9,
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              width: 128,
                              height: 22,
                              child: Center(
                                child: Text(
                                  maxLines: 1,
                                  temp,
                                  style: TextStyle(
                                    color: Color(0xFF700C9F),
                                    fontSize: 15,
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 125,
                      top: -20,
                      child: Container(
                        width: 65,
                        height: 75,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  'assets/wallet/daiamonds-in-banner.gif')),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 104,
                  height: 27,
                  decoration: ShapeDecoration(
                    color: Color(0xFFE31EAC),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  child: SizedBox(
                    width: 92,
                    height: 17,
                    child: Text(
                      'exchange diamonds'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              Divider(
                color: Colors.white,
                thickness: 1,
                height: 30,
              ),
              InkWell(
                onTap: () {
                  controller.showDetails.value = !controller.showDetails.value;
                },
                child: Row(
                  children: [
                    Text(
                      'عرض السجل', //
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Obx(() => Icon(
                          controller.showDetails.value
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: Colors.white,
                        )),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _agencyDetails() {
    final appcontroller = Get.find<AppController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _agencyDetailsItem("أيام\n البث", controller.days.toString()),
        _agencyDetailsItem("عدد\n الساعات", controller.hours.toString()),
        _agencyDetailsItem(
            "عدد\n الداعمين", controller.numOfDonitores.toString()),
        _agencyDetailsItem(
            "التحصيل\n اليومي", controller.dailySupports.toString()),
      ],
    );
  }

  Widget _agencyDetailsItem(String title, String value) {
    return Container(
      padding: EdgeInsets.all(5),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            alignment: Alignment.center,
            margin: EdgeInsets.only(bottom: 10),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Color(0xff4A00D6),
                borderRadius: BorderRadius.circular(12)),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 9),
            ),
          ),
          Text(
            value,
            style: TextStyle(color: Colors.black, fontSize: 13),
          )
        ],
      ),
    );
  }

  Widget _Viewlog() {
    return Container(
      height: Utils.iphoneSize(109, height: false),
      width: Utils.iphoneSize(337, height: false),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9), color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _contanier("أيــــام\nالبـــث", "35"),
                _contanier('عـــــــدد\nالساعات', "2"),
                _contanier('عــــــــدد\nالداعمين', "5"),
                _contanier('التحصيل\nاليومــي', "7"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _contanier(text, num) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 70,
          height: 60,
          decoration: ShapeDecoration(
            color: Color(0xFF5C00CC),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
          ),
          child: SizedBox(
            width: 56.01,
            height: 40.16,
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  height: 1.27,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 9,
        ),
        Center(
            child: Text(
          num,
          style: TextStyle(
              color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
        ))
      ],
    );
  }
}
