import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/store_product.dart';
import '../../../Service/util.dart';
import '../style.dart';

class CongratsBuy extends StatelessWidget {
  final StoreProduct product;

  const CongratsBuy({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.only(
        left: Utils.iphoneSize(50, height: false),
        right: Utils.iphoneSize(50, height: false),
        bottom: Utils.iphoneSize(120, height: true),
        top: Utils.iphoneSize(380, height: true),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Card(
            color: Colors.transparent,
            shadowColor: Colors.transparent,
            child: Container(
              height: Utils.iphoneSize(380, height: false),
              width: Utils.iphoneSize(300, height: false),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: congratsBuyGrad,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: Utils.iphoneSize(122, height: true),
                    width: Utils.iphoneSize(273, height: false),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: MyImage(
                            path: product.image,
                            defaultPath: product.image,
                          ).myImageProvider(),
                        )),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: Utils.iphoneSize(10, height: true),
                      ),
                      FittedBox(
                        child: Text(
                          textAlign: TextAlign.center,
                          style: textStyleXBig,
                          'congrats buy'.tr,
                        ),
                      ),
                      SizedBox(
                        height: Utils.iphoneSize(10, height: true),
                      ),
                      Get.locale == const Locale('ar')
                          ? FittedBox(
                              child: Text(
                                style: textStyleSmall,
                                'تم إضافة ${product.nameAr} إلى حقيبتك الخاصة',
                              ),
                            )
                          : FittedBox(
                              child: Text(
                                style: textStyleSmall,
                                '${product.nameEn} added to your bag',
                              ),
                            ),
                      SizedBox(
                        height: Utils.iphoneSize(10, height: true),
                      ),
                      Get.locale == const Locale('ar')
                          ? FittedBox(
                              child: Text.rich(
                                maxLines: 1,
                                style: textStyleXSmall,
                                TextSpan(
                                    text: 'يمكنك استخدام العنصر لمدة',
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: ' ${product.period} ',
                                      ),
                                      TextSpan(
                                          text: (product.period ?? 0) > 10
                                              ? 'يوم'
                                              : 'أيام'),
                                    ]),
                              ),
                            )
                          : Flexible(
                              child: Text.rich(
                                maxLines: 1,
                                style: textStyleXSmall,
                                TextSpan(
                                    text: 'you can use item for',
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: ' ${product.period} ',
                                      ),
                                      const TextSpan(text: 'days'),
                                    ]),
                              ),
                            ),
                      SizedBox(
                        height: Utils.iphoneSize(20, height: true),
                      ),
                      MyElevatedButton(
                        onPressed: () {
                          Get.toNamed(AppRoute.BAG);
                        },
                        borderRadius: BorderRadius.circular(17),
                        color: amberButton,
                        child: Text(
                          style: textStyleSmallBlack,
                          'go to bag'.tr,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                margin: const EdgeInsets.only(
                  left: 0,
                  top: 5,
                ),
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: purpleButton,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white60,
                  ),
                  child: const Icon(Icons.close),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: EdgeInsets.only(top: Utils.iphoneSize(100, height: true)),
              height: Utils.iphoneSize(90, height: false),
              width: Utils.iphoneSize(90, height: false),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: purpleWhiteButton,
              ),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: greyBorder, width: 4),
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage('assets/homecats/congrats-buy.png'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
