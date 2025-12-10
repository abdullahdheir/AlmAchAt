import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:alma_chat/screen/wallet/controllers/wallet_controller.dart';
import 'package:alma_chat/screen/wallet/style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class BuyCoins extends GetView<WalletController> {
  const BuyCoins({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
          appBar: const PreferredSize(
            preferredSize: Size.fromHeight(
              250,
            ),
            child: AppBarWidget(),
          ),
          body: Column(children: [
            Stack(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height / 4,
                  width: MediaQuery.of(context).size.width,
                  decoration: const BoxDecoration(
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(30)),
                    image: DecorationImage(
                        alignment: Alignment.bottomCenter,
                        fit: BoxFit.cover,
                        image: AssetImage('assets/wallet/coins-screen.gif')),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 3.5,
                  width: MediaQuery.of(context).size.width,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: Utils.iphoneSize(55, height: false),
                      width: Utils.iphoneSize(280, height: false),
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(11),
                        boxShadow: [
                          BoxShadow(
                            color: orangeContainer,
                            offset: const Offset(1, 3),
                            blurRadius: 5,
                          )
                        ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: coinsYouOwned,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Flexible(
                                  child: FittedBox(
                                    child: Text(
                                        style: coinsText.copyWith(fontSize: 15),
                                        'أنت تمتلك'),
                                  ),
                                ),
                                Flexible(
                                  child: FittedBox(
                                    child: Text(
                                        style: coinsText.copyWith(fontSize: 14),
                                        'you own'),
                                  ),
                                ),
                              ],
                            ),
                            VerticalDivider(
                              color: brownText,
                              width: 20,
                              thickness: 1.3,
                              indent: 5,
                              endIndent: 5,
                            ),
                            Flexible(
                              child: FittedBox(
                                child: Text(
                                    style: coinsText.copyWith(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w700),
                                    Utils.moneyFormatter(
                                        controller.appController.user?.coins ??
                                            0)),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(4),
                              child: Image(
                                image: AssetImage(
                                  'assets/wallet/coins-in-banner.gif',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
            Container(
              
              margin: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              height: Utils.mySize(context, 80, height: true),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xffFFF6DC),
          ),
        child: Row(
          children: [
            Container(
              height:Utils.mySize(context, 80, height: true),
              width: Utils.mySize(context, 80, height: false),
              child: Image.asset("assets/images/money.gif",fit: BoxFit.contain,)),
            Expanded(child: Text("buynote".tr))
          ],
        ),

            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: Image(
                    width: Utils.iphoneSize(50, height: false),
                    height: Utils.iphoneSize(50, height: false),
                    image: const AssetImage('assets/wallet/packege-maded.gif'),
                  ),
                ),
                Flexible(
                    child: FittedBox(
                        child: Text(
                            style: coinsText.copyWith(fontSize: 16),
                            'available packages'.tr))),
                const SizedBox(
                  width: 5,
                ),
                Container(
                  height: 1.2,
                  width: Utils.iphoneSize(230, height: false),
                  color: brownText,
                )
              ],
            ),
            controller.loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Expanded(
                    child: GridView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: controller.products.length,
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.57,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 5,
                      ),
                      itemBuilder: (context, index) {
                        final item = controller.products[index];
                        return _card(context, item);
                      },
                    ),
                  ),
          ])),
    );
  }

  Widget _card(BuildContext context, ProductDetails item) {
    return Column(
      children: [
        Container(
          height: Utils.iphoneSize(150, height: false),
          width: Utils.iphoneSize(120, height: false),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 4),
            borderRadius: BorderRadius.circular(11),
            color: orangeLightContainerBuy,
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(248, 210, 112, 0.41),
                offset: Offset(3, 3),
                blurRadius: 3,
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: brownLightContainer,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: FittedBox(
                      child: Text(style: coinsCountText, 'num. of coins'.tr)),
                ),
              ),
              Image(
                  height: Utils.iphoneSize(70, height: false),
                  width: Utils.iphoneSize(70, height: false),
                  image: const AssetImage('assets/wallet/coins-in-banner.gif')),
              Text(item.id,
                  style:
                      diamondsExchangeText.copyWith(color: brownLightTextBuy)),
            ],
          ),
        ),
        SizedBox(
          height: Utils.iphoneSize(10, height: true),
        ),
        GestureDetector(
          onTap: () {
            controller.purchaseItem(context, item);
            // bottomSheetBuyCoins(coins, dollars);
          },
          child: Container(
            height: Utils.iphoneSize(45, height: false),
            width: Utils.iphoneSize(120, height: false),
            decoration: BoxDecoration(
                gradient: buyCoins,
                border: Border.all(color: Colors.white, width: 4),
                borderRadius: BorderRadius.circular(9),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(248, 210, 112, 0.41),
                    offset: Offset(3, 3),
                    blurRadius: 3,
                  )
                ]),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.price, style: dollarBuyText),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
